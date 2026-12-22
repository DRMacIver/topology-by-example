# PFA: k₂ + countably tight + countable-dimensional implies pseudoradial

Status: informal, 2026-12-22, also [proved in Lean](../../../content/theorems/pfa-continuum-aleph-two-k2-countably-tight-countable-dimensional-implies-pseudoradial.md). Independent check: passed. A separate agent that saw only this note rederived every step and found no gap; its small repairs are included. Self-contained.

## Theorem (PFA)

Let X be k₂, countably tight and countable-dimensional (X = ⋃ A_n, every subspace A_n zero-dimensional). Then X is pseudoradial. No separation axiom is assumed.

Definitions: a set is *radially closed* if it contains all limits of convergent transfinite sequences of its points. X is pseudoradial if radially closed sets are closed. X is k₂ if a set is closed whenever its preimages under all continuous maps from compact
Hausdorff spaces are closed.

## 0. Setup

A radially closed set is a union of classes of topologically indistinguishable points (use constant sequences), so we may pass to the T₀ quotient. Then distinct points of A_n are separated by clopen subsets of A_n.
Suppose 𝒜 ⊂ X is radially closed and not closed. Take a compact Hausdorff K and a continuous g: K → X with H = g⁻¹(𝒜) not closed.

As H is not compact, there is a decreasing well-ordered chain of closed subsets of K, all meeting H, whose intersection misses H. Let κ be the least length of one. Then κ is an infinite regular cardinal, and:

(0) *If fewer than κ closed subsets of K have the property that all finite intersections meet H, then the whole intersection meets H.* (Take a failing family of least size λ. If λ were infinite, its partial intersections would form a chain of length λ < κ of the forbidden kind.)

**Posets.** A *condition* is a decreasing sequence Θ = (Θ_ξ), ξ < κ, of nonempty closed subsets of K with Θ_ξ = cl(H ∩ Θ_ξ) and Θ* ∩ H = ∅, where Θ* = ⋂ Θ_ξ. Θ* is nonempty by compactness. Let Θ' ≤ Θ if for each ξ there is η with Θ'_η ⊂ Θ_ξ.
Then Θ'* ⊂ Θ*. The set 𝒫 of conditions is nonempty: replace each Θ_ξ of a chain as above by cl(H ∩ Θ_ξ).

(i) *Restriction.* If O ⊂ K is open and meets Θ*, some Θ' ≤ Θ has Θ'* ⊂ O. (Let q ∈ O ∩ Θ*, let N ⊂ O be a closed neighbourhood of q, and Θ'_ξ = cl(H ∩ Θ_ξ ∩ N). This is nonempty as q ∈ cl(H ∩ Θ_ξ).)

(ii) *Closure.* A decreasing sequence (Θ^i), i < λ, of conditions has a lower bound if λ ≤ κ. (Let Θ_ξ = cl(H ∩ ⋂{Θ^i_ξ : i ≤ ξ, i < λ}). Fewer than κ sets are intersected. For i_1 < … < i_k ≤ ξ some Θ^{i_k}_η lies in all Θ^{i_j}_ξ, so finite intersections meet H, and (0) applies.
For η ≥ i, ξ we have Θ_η ⊂ Θ^i_ξ.)

(iii) *Escape.* Every Θ and every q ∈ Θ* have an open U ∋ g(q) and a Θ' ≤ Θ with g(Θ'*) ∩ U = ∅. (Otherwise, for each open U ∋ g(q), some H ∩ Θ_ξ ⊂ g⁻¹(U), since else Θ'_ξ = cl(H ∩ Θ_ξ ∖ g⁻¹(U)) would do.
Choose a_ξ ∈ H ∩ Θ_ξ. Then g(a_ξ) → g(q), a sequence in 𝒜 of length κ with a limit outside 𝒜.)

If κ > ω, then 𝒫 is closed under decreasing sequences of every length ≤ ω₁. If κ = ω, (ii) gives lower bounds only for sequences of length ω. In that case PFA is used once more, in section 5, to get the same for ω₁.

## 1. A good piece

Let E_n = g⁻¹(A_n).

**Claim.** There are n and Θ⁰ such that for every Θ ≤ Θ⁰ the set E_n ∩ Θ* is nonempty and g is not constant on it.

Otherwise choose Θ⁰ ≥ Θ¹ ≥ … so that, for each n, g is constant on E_n ∩ (Θ^{n+1})* (possibly empty). A lower bound Θ has g(Θ*) countable, say contained in {z_0, z_1, …}. Descend again: given Ψ^m, if z_m ∈ g((Ψ^m)*), use (iii) to get
Ψ^{m+1} ≤ Ψ^m with z_m ∉ g((Ψ^{m+1})*); otherwise let Ψ^{m+1} = Ψ^m. A lower bound Ψ has g(Ψ*) = ∅, but Ψ* ≠ ∅.

Fix such n and Θ⁰, write A = A_n, E = E_n, and let 𝒫 mean the conditions below Θ⁰ from now on.

## 2. Generic decisions

For W clopen in A choose open U_W ⊂ X with U_W ∩ A = W, and let O_W = g⁻¹(U_W). All these objects are fixed in V. O_W ∩ O_{A∖W} contains no Θ*, since it misses E. Every Θ has a Θ' ≤ Θ with Θ'* ⊂ O_W or Θ'* ⊂ O_{A∖W}: take w ∈ E ∩ Θ* and apply (i).

Let G ⊂ 𝒫 be generic. By closure and density, countable subsets of G have lower bounds in G. By closure, sequences of length ω₁ of elements of V that lie in V[G] are in V. Let x = {W : Θ* ⊂ O_W for some Θ ∈ G}. For each W exactly one of W, A ∖ W is in x, ∅ ∉ x, and x is closed under finite intersections (W, W', A ∖ (W ∩ W') in x would give Θ ∈ G
with Θ* in the three sets O, which have no common point in E).

(a) *For each y ∈ A some W ∋ y is not in x.* Given Θ, take w ∈ E ∩ Θ* with g(w) ≠ y and W clopen in A with y ∈ W, g(w) ∉ W. By (i) some Θ' ≤ Θ has Θ'* ⊂ O_{A∖W}.

Call T ⊂ E *positive* if T ∩ Θ* ≠ ∅ for all Θ ∈ G. Call a countable S ⊂ E *W-positive* if g(S) ∩ W ≠ ∅ for all W ∈ x.

(b) *Every positive T contains a countable W-positive S.* Otherwise choose recursively, for α < ω₁, sets W_α ∈ x disjoint from {g(t_β) : β < α}, Θ^α ∈ G below all Θ^β, β < α, with (Θ^α)* ⊂ O_{W_α}, and t_α ∈ T ∩ (Θ^α)*. The sequence is in V.
In V take v ∈ ⋂_α cl{t_β : β ≥ α}, by compactness of K. Then v ∈ (Θ^α)* ⊂ O_{W_α} for all α. By continuity and countable tightness g(v) ∈ cl{g(t_β) : β < α} for some α < ω₁. But U_{W_α} is a neighbourhood of g(v), and U_{W_α} ∩ A = W_α contains none of these points.

(c) *If S is countable and W-positive, some Θ ∈ G has g(Θ*) ⊂ cl g(S).* Let Q = X ∖ cl g(S). Otherwise, by (i) and genericity, some Θ ∈ G has Θ* ⊂ g⁻¹(Q). Below any Θ' ≤ Θ take w ∈ E ∩ Θ'* and a clopen W of A with g(w) ∈ W ⊂ Q, and by (i) Θ'' ≤ Θ' with Θ''* ⊂ O_W. By genericity
some W ∈ x lies in Q, so W ∩ g(S) = ∅, a contradiction.

## 3. The second forcing

Work in V[G], with θ regular and so large that the power sets of all E^k, 𝒫, the topology of X and x are in H(θ). For countable models N ∈ M implies N ⊂ M, so ∈-chains are transitive. A condition p is a finite ∈-chain 𝓜_p of countable elementary submodels M of H(θ) containing g, X, A, E, K, 𝒫, G, x and W ↦ U_W, with triples (u_M, W_M, a_M), M ∈ 𝓜_p, each lying in all later models, such that

1. u_M ∈ E ∩ Θ* for all Θ ∈ G ∩ M, and g(u_M) ∈ cl g(S) for every countable W-positive S ∈ M;
2. W_M is clopen in A, g(u_M) ∈ W_M, W_M ∉ x;
3. a_M is 0 or N ∩ ω₁ for some N ∈ 𝓜_p ∩ M;
4. if N, M ∈ 𝓜_p, N ∈ M and N ∩ ω₁ > a_M, then g(u_N) ∈ W_M.

The order ℚ is reverse inclusion. *Extension:* if p ∈ M, then M can be put on top of p. By (c), genericity and closure under countable sequences some Θ ∈ G is below all members of G ∩ M and has g(Θ*) ⊂ cl g(S) for the countably many S in question.
Take u_M ∈ E ∩ Θ*, W_M from (a), and a_M the largest N ∩ ω₁ with N ∈ 𝓜_p, or 0.

*Properness.* Let M* be a countable elementary submodel of a larger H(λ) containing everything relevant and p, let M = M* ∩ H(θ), and let q be p with M on top as above. Let D ∈ M* be dense and r ≤ q; we may assume r ∈ D. Let r₀ = r ∩ M, which is in M, and let M = K_1 ∈ … ∈ K_k
be the models of r not in r₀. Let Λ be the set of (u_1, …, u_k) ∈ E^k for which some r' ∈ D has r₀ as an initial segment and exactly k further models, with these points u_i in order. Then Λ ∈ M* and Λ ∈ H(θ), so Λ ∈ M. Write Qu φ(u) for "{u ∈ E : φ(u)} is positive". Then Qu_1 … Qu_k (u_1, …, u_k) ∈ Λ.
Indeed T = {u : (u_{K_1}, …, u_{K_{k−1}}, u) ∈ Λ} is in K_k and contains u_{K_k}. If it were not positive, some Θ ∈ G ∩ K_k would have T ∩ Θ* = ∅, against u_{K_k} ∈ Θ*. Continue downwards.

Let W be the intersection of A and all W_K, K ∈ r ∖ r₀, with a_K < M ∩ ω₁. By 2 (for K = M) and 4 (for later K), g(u_M) ∈ W. Choose u_1, …, u_k ∈ M in turn with g(u_i) ∈ W, keeping the remaining quantifiers true: the set of suitable u_i is positive and in M, so by (b) it contains a countable
W-positive S ∈ M. Then S ⊂ M and g(u_M) ∈ cl g(S), and W is open in A, so some u_i ∈ S has g(u_i) ∈ W. By elementarity there is r' ∈ D ∩ M witnessing (u_1, …, u_k) ∈ Λ. Then r ∪ r' is a condition: it is an ∈-chain,
and the only new instances of 4 are for N ∈ r' ∖ r₀ and K ∈ r ∖ r₀ with N ∩ ω₁ > a_K. Then a_K < M ∩ ω₁, so g(u_N) ∈ W ⊂ W_K. So q is (M*, ℚ)-generic.

## 4. The contradiction

𝒫 * ℚ is proper. By PFA a filter meeting ω₁ suitable dense sets gives in V an uncountable set I ⊂ ω₁ and, for δ ∈ I, points u_δ ∈ E, clopen W_δ ∋ g(u_δ) of A, and a_δ ∈ (I ∩ δ) ∪ {0}, such that

- g(u_η) ∈ W_δ whenever η ∈ I and a_δ < η ≤ δ;
- for every finite union Z of sets W_δ there are Θ ∈ 𝒫 and ζ < ω₁ with Θ* ⊂ O_{A∖Z}, and u_δ ∈ Θ* for all δ ∈ I with δ > ζ.

For the second item: Z ∉ x, so A ∖ Z ∈ x. Fix Θ ∈ G with Θ* ⊂ O_{A∖Z}. It lies in some model of the generic chain, hence in all later ones, and 1 applies. The dense sets are: for each α, those deciding some δ > α in I; for each δ, those deciding whether δ ∈ I and the values u_δ, W_δ, a_δ; for each finite s ⊂ ω₁, those deciding s ⊄ I or the values Θ, ζ for Z = ⋃{W_δ : δ ∈ s}.

By induction on δ ∈ I, the set {g(u_η) : η ∈ I, η ≤ δ} is covered by finitely many W_η: W_δ covers the part η > a_δ, and the induction hypothesis for a_δ covers the rest.

Let v ∈ K be in the closure of {u_δ : δ ∈ I, δ > α} for every α < ω₁. By continuity and countable tightness g(v) ∈ cl{g(u_η) : η ≤ δ} for some δ. Let Z be a finite union of sets W_η covering these points, with Θ as above. Then v ∈ Θ* ⊂ O_{A∖Z}. So U_{A∖Z} is a
neighbourhood of g(v), and it contains none of the points g(u_η), η ≤ δ. This is a contradiction. ∎

## 5. The case κ = ω

The only thing to supply is a poset closed under sequences of length ω₁, with (i), (iii) and Θ* ≠ ∅.
There are closed Θ_0 ⊃ Θ_1 ⊃ … and h_n ∈ H ∩ Θ_n with ⋂ Θ_n ∩ H = ∅. Extend n ↦ h_n to a continuous φ: βω → K. Replace K by βω, g by g∘φ, E_n by (g∘φ)⁻¹(A_n), and H by its preimage H', so ω ⊂ H' and H' ∩ (βω ∖ ω) = ∅.
Let 𝒫 be the set of infinite C ⊂ ω, with C ≤ C' if C ∖ C' is finite, and C* = cl C ∖ ω.
(i) holds since the sets C* form a base of βω ∖ ω. For (iii), if C does not converge to g(φ(v)), some open U ∋ g(φ(v)) has C' = {n ∈ C : g(h_n) ∉ U} infinite, and g(φ(C'*)) ∩ U = ∅. It cannot converge to it, since g(h_n) ∈ 𝒜 and g(φ(v)) ∉ 𝒜.
PFA gives 𝔱 = ω₂, so decreasing sequences of length ≤ ω₁ have lower bounds. Sections 1 to 4 now apply unchanged.

## Consequences

- If ZFC + PFA is consistent, ZFC does not prove that a k₂, countably tight, countable-dimensional space that is not pseudoradial exists. So ZFC does not prove that any set containing these four properties is a full cube.
- This does not lower the bound of 42 ([replay](README.md#effect-on-the-bound)). It says nothing about models of CH or ◇. Under ◇ such spaces exist (Fedorchuk's compactum), so the implication is independent of ZFC if ZFC + PFA is consistent.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
