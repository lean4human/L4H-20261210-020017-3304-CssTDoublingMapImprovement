# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Berardini et al.’s CSS-T doubling-map question on improving the distance

## Original statement

    Do there exist a binary CSS pair $C_2\subseteq C_1\subseteq\mathbb F_2^n$ with $\dim C_2<\dim C_1$ and an admissible linear map $\phi:C_1\to\mathbb F_2^n$ such that the graph extension for $\phi$ has strictly larger CSS distance than the identity graph extension for the same pair?
    
    $$d(C_1^{N_\phi},C_2^{N_\phi})>d(C_1^{N_I},C_2^{N_I}).$$

## Source or original work

    Elena Berardini, Reza Dastbasteh, Josu Etxezarreta Martinez, Shreyas Jain and Olatz Sanz Larrarte. Asymptotically good CSS-T codes and a new construction of triorthogonal codes. arXiv:2412.08586v2, 20 June 2025. arXiv:2412.08586v2, PDF p. 5, Remark 1. The distance question is restated in §VI, PDF p. 10.

## Definitions and assumptions

    For $C\subseteq C_1$ and a linear map $\psi:C_1\to\mathbb F_2^n$, put $C^{N_\psi}=\{(x,\psi(x)):x\in C\}\subseteq\mathbb F_2^{2n}$. The identity comparison uses $I(x)=x$. The map $\phi$ is admissible if for all $x,y\in C_1$ and $z\in C_2$ the following holds.
    
    $$\sum_{i=1}^n x_i y_i z_i+\sum_{i=1}^n\phi(x)_i\phi(y)_i\phi(z)_i=0\quad\text{in }\mathbb F_2.$$
    
    For a nested binary pair $B\subseteq A$, the CSS distance $d(A,B)$ is the minimum Hamming weight in $(A\setminus B)\cup(B^\perp\setminus A^\perp)$, with orthogonal complements taken for the standard binary dot product. Both extensions have length $2n$ and encode $\dim C_1-\dim C_2$ logical qubits. Proposition 3 gives the same distance for the identity and for any coordinate permutation.
