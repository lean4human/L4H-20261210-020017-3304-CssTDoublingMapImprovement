import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.SesquilinearForm.Orthogonal
import Mathlib.Tactic

open scoped BigOperators
open Module

noncomputable def BerardiniCssT.cssDistance {ι : Type*} [Fintype ι]
    (C₂ C₁ : Submodule (ZMod 2) (ι → ZMod 2)) : ℕ :=
  sInf ({d | ∃ x, x ∈ C₁ ∧ x ∉ C₂ ∧ hammingNorm x = d} ∪
    {d | ∃ z, z ∈ C₂.orthogonalBilin (dotProductBilin (ZMod 2) (ZMod 2)) ∧
      z ∉ C₁.orthogonalBilin (dotProductBilin (ZMod 2) (ZMod 2)) ∧ hammingNorm z = d})

def BerardiniCssT.extension {n : ℕ} {C C₁ : Submodule (ZMod 2) (Fin n → ZMod 2)}
    (h : C ≤ C₁) (φ : C₁ →ₗ[ZMod 2] (Fin n → ZMod 2)) :
    Submodule (ZMod 2) (Fin n ⊕ Fin n → ZMod 2) :=
  LinearMap.range
    ((LinearEquiv.sumArrowLequivProdArrow (Fin n) (Fin n) (ZMod 2) (ZMod 2)).symm.toLinearMap
      ∘ₗ (C.subtype.prod (φ ∘ₗ Submodule.inclusion h)))

def BerardiniCssT.admissible {n : ℕ} (C₂ C₁ : Submodule (ZMod 2) (Fin n → ZMod 2))
    (h : C₂ ≤ C₁) (φ : C₁ →ₗ[ZMod 2] (Fin n → ZMod 2)) : Prop :=
  ∀ (x y : C₁) (z : C₂),
    (∑ i, x.val i * y.val i * z.val i) +
      (∑ i, φ x i * φ y i * φ ⟨z.val, h z.property⟩ i) = 0

def BerardiniCssT.claim : Prop :=
  ∃ (n : ℕ) (C₂ C₁ : Submodule (ZMod 2) (Fin n → ZMod 2)) (h : C₂ ≤ C₁),
    finrank (ZMod 2) C₂ < finrank (ZMod 2) C₁ ∧
      ∃ φ : C₁ →ₗ[ZMod 2] (Fin n → ZMod 2), BerardiniCssT.admissible C₂ C₁ h φ ∧
        BerardiniCssT.cssDistance (BerardiniCssT.extension h φ) (BerardiniCssT.extension (le_refl C₁) φ) >
          BerardiniCssT.cssDistance (BerardiniCssT.extension h C₁.subtype) (BerardiniCssT.extension (le_refl C₁) C₁.subtype)

def wishpool_target_prop : Prop := BerardiniCssT.claim
