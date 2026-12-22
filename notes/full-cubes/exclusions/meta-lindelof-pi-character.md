# V = L: countably paracompact + submetacompact + density ≤ c + countable π-character implies meta-Lindelöf

Status: informal, 2026-12-22, also [proved in Lean](../../../content/theorems/gch-diamond-stat-countably-paracompact-submetacompact-implies-meta-lindelof.md). Independent check: passed. A separate agent that saw only this note rederived every step and found no gap; its small repairs are included. Self-contained.

## Theorem

Assume CH, 2^{ω₁} = ω₂ and ◇(S) for every stationary S ⊂ ω₁; all of this holds under V = L. Let X be countably paracompact and submetacompact, with a dense set of at most c points and countable π-character. Then X is meta-Lindelöf. No separation axiom is assumed.

Here π-character is countable if every point x has a countable family of nonempty open sets such that every neighbourhood of x contains one of them. A family of closed sets is *discrete* if every point has a neighbourhood that meets at most one member; then the union of every subfamily is closed.

We may assume that X is nonempty. Fix a dense set D = {d_β : β < ω₁}, possibly with repetitions, and let D_δ = {d_β : β < δ}.

**Lemma 0.** Let (C_i), i ∈ I, be a discrete family of nonempty closed sets and p: I → ω. There is a locally finite family of open sets (U_k), k ∈ ω, with C_i ⊂ U_{p(i)} for all i. *Proof.* The sets X ∖ ⋃{C_i : p(i) ≠ k} form a countable open cover. By countable paracompactness
it has a locally finite open refinement, which can be taken of the form (U_k) with U_k contained in the k-th set. If p(i) = k, the other U_j miss C_i. ∎

**Lemma 1.** A discrete family of nonempty closed sets has at most ω₁ members. *Proof.* Suppose (C_α), α < ω₂, is one, and x_α ∈ C_α. There are at most (2^{ω₁})^ω = ω₂ sequences T = (T_k) of subsets of D; list them as T^α, α < ω₂, with repetitions if necessary. Let p(α) be the least k with x_α ∉ cl T^α_k if x_α ∈ cl T^α_k holds for only finitely many k,
and 0 otherwise. Take (U_k) from Lemma 0 and α with T^α_k = U_k ∩ D for all k. By local finiteness x_α is in cl U_k for only finitely many k, so k = p(α) has x_α ∉ cl(U_k ∩ D) = cl U_k. But x_α ∈ U_k. ∎

**Lemma 2.** Let (C_α), α < ω₁, be a discrete family of closed sets, possibly empty, with C_α ⊂ G_α open. (Lemma 0 is applied to the nonempty members.) There are open W_α with C_α ⊂ W_α ⊂ G_α such that every point of X is in at most countably many W_α.

*Proof.* Let S be the set of δ < ω₁ such that C_α ∩ cl D_δ ≠ ∅ for some α ≥ δ.

*S is not stationary.* Suppose it is. For δ ∈ S choose α(δ) ≥ δ and x_δ ∈ C_{α(δ)} ∩ cl D_δ. After intersecting S with a club we may assume α(δ) < δ' for δ < δ' in S, so δ ↦ α(δ) is injective. By ◇(S) there are sequences T^δ = (T^δ_k)_k of subsets of D_δ, δ ∈ S, such that for every sequence (T_k) of subsets
of D the set of δ ∈ S with T^δ_k = T_k ∩ D_δ for all k is stationary. (Code ω × ω₁ by ω₁, guess sets of indices β rather than subsets of D, and use the club of δ closed under the coding.) Let p(α(δ)) be the least k with x_δ ∉ cl T^δ_k if x_δ ∈ cl T^δ_k holds for only finitely many k; let p be 0 elsewhere. Take (U_k) from Lemma 0, and δ ∈ S with T^δ_k = U_k ∩ D_δ for all k. By local finiteness
x_δ is in cl(U_k ∩ D_δ) for only finitely many k. So x_δ ∉ cl(U_k ∩ D_δ) for k = p(α(δ)). But U_k is an open neighbourhood of x_δ and x_δ ∈ cl D_δ, so x_δ ∈ cl(U_k ∩ D_δ), a contradiction.

So there is a club E with 0 ∈ E and E ∩ S = ∅; note 0 ∉ S, since D_0 = ∅. For α < ω₁ let δ(α) = max(E ∩ (α + 1)), and W_α = G_α ∖ cl D_{δ(α)}. As δ(α) ≤ α and δ(α) ∉ S, W_α contains C_α. If d_β ∈ W_α then δ(α) ≤ β, so α is less than the next element of E above β. So each d_β is in only
countably many W_α. Now let x ∈ X, with a countable π-base (B_i) at x. If x were in uncountably many W_α, one B_i would be contained in uncountably many of them, and so would a point of D ∩ B_i. ∎

*Proof of the theorem.* Let 𝒰 be an open cover, and (𝒱_n) open refinements covering X as in the definition of submetacompactness. The sets F_{n,k} = {x : x is in at most k members of 𝒱_n} are closed and cover X. Fix n. By induction on k we find a point-countable family 𝒲_k of open sets, each contained in a member of 𝒰, which covers F_{n,k}.
Let 𝒲_0 = ∅. Given 𝒲_{k−1}, the set Z = F_{n,k} ∖ ⋃𝒲_{k−1} is closed, and each of its points is in exactly k members of 𝒱_n. For s ⊂ 𝒱_n with k elements let C_s = Z ∩ ⋂s. These sets partition Z and are open in Z, so they form a discrete family of closed sets in X. By Lemma 1 at most ω₁ of them are nonempty.
By Lemma 2 there are point-countable open sets W_s with C_s ⊂ W_s ⊂ ⋂s. Let 𝒲_k = 𝒲_{k−1} ∪ {W_s}. The union of all these families, over n and k, is a point-countable open refinement of 𝒰. ∎

## Consequences

- If ZFC is consistent, it does not prove that a countably paracompact, submetacompact space of density at most c with countable π-character that is not meta-Lindelöf exists. This needs no large cardinals.
- Subparacompact implies submetacompact, so ZFC does not prove fullness of any set of properties containing countably-paracompact, meta-lindelof, density-at-most-c, countable-pi-character and one of submetacompact, subparacompact.
- The theorem is not provable in ZFC: a Cantor tree over an uncountable Q-set is a counterexample where one exists.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
