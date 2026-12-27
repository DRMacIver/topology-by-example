# V = L: countably paracompact spaces that are close to Lindelöf are Lindelöf

The argument of 2026-12-22 is formalised in [DiamondCovers](../../../lean/TopologyByExample/Theorems/DiamondCovers). See the [clopen partition](../../../content/theorems/diamond-stat-clopen-partition.md) and the [non-Lindelöf case](../../../lean/TopologyByExample/Theorems/DiamondCovers/Consequences.lean). A separate agent checked every step, found no gap, and shortened Step 1.

## Theorem

Assume ♢_stat (`diamond-for-stationary-systems`; it holds in L). Let X be countably paracompact, meta-Lindelöf and weakly locally compact, with a dense set of size at most 𝔠.
If X is not Lindelöf, then X is the union of infinitely many pairwise disjoint nonempty clopen sets, indexed by an infinite set. No separation axiom is assumed.

**Corollary.** If X also has only finitely many clopen sets (for example, if it is connected or has finitely generated homology), or is pseudocompact, then X is Lindelöf, and therefore weakly Lindelöf, paracompact and submetacompact.

So, if ZFC is consistent, it does not prove that a space exists that is countably paracompact, meta-Lindelöf, weakly locally compact, of density at most 𝔠, with finitely generated homology (or pseudocompact), and is

- not weakly Lindelöf, or
- not submetacompact.

These two examples were needed for a set of 35 properties with countable paracompactness and submetacompactness in place of countable metacompactness.
A third needed example is ruled out in [one](meta-lindelof-pi-character.md) and [another](meta-lindelof-tightness.md) way.

## Proof

*Setting.* X is locally relatively compact (Lean: `weakly-locally-compact-countably-paracompact-meta-lindelof-implies-locally-relatively-compact`). Take a point-countable open cover 𝒱 by nonempty sets with compact closure.
Each member meets the dense set, and each dense point is in countably many members, so |𝒱| ≤ 𝔠 = ℵ₁ (♢ gives CH). If 𝒱 has a countable subcover, X is σ-compact, so Lindelöf. Otherwise write 𝒱 = {V_β : β < ω₁}, and for α < ω₁ put
X_α = ⋃{V_β : β < α}. This is an increasing open family with union X, continuous at limits, and no X_α is X. Let S be the set of limit α < ω₁ such that X_α is not closed.

*Claim. S is not stationary.* Suppose it is. For α ∈ S choose x_α ∈ cl X_α ∖ X_α. Note that x_α ∈ V_β implies β ≥ α.

**Step 1 (a locally finite family).** For α < ω₁ let D_α = {x_γ : γ ∈ S, γ < α}, a countable set. By point-countability there is a club C₀ such that for α ∈ C₀ every V_β that meets D_α has β < α. Let T = S ∩ C₀, which is stationary.
Then each V_β contains x_α for at most one α ∈ T. Indeed if α < α' are in T and x_α ∈ V_β, then V_β meets D_α', so β < α', whereas x_α' ∈ V_β would give β ≥ α'. So the family (x_α), α ∈ T, is locally finite.

**Step 2 (from partitions of the points to partitions of the cover).** For every f : T → ω there is h : ω₁ → ω such that for all α ∈ T,

  x_α ∉ cl ⋃{V_β : h(β) ≤ f(α)}.

Let F_n be the closure of {x_α : f(α) ≥ n}. By Step 1, ⋂F_n = ∅. By countable paracompactness (Lean: `countably-paracompact-decreasing-closed-sets`) there are open O_0 ⊇ O_1 ⊇ … with F_n ⊆ O_n and ⋂ cl O_n = ∅.
As cl V_β is compact, some O_n misses V_β. Let h(β) be the least such n. If h(β) ≤ f(α) then O_{f(α)} ⊆ O_{h(β)} misses V_β. So the open set O_{f(α)} ∋ x_α misses the union.

**Step 3 (partitions of the cover are caught at a bounded level).** For every h : ω₁ → ω there is a club C such that for all α ∈ C and all x ∈ cl X_α there is n with

  x ∈ cl ⋃{V_β : β < α, h(β) ≤ n}.

Let U_n = ⋃{V_β : h(β) ≤ n}. The closed sets X ∖ U_n decrease to ∅, so there are open G_n ⊇ X ∖ U_n with ⋂ cl G_n = ∅. For each β and n the compact set cl V_β is covered by G_n together with finitely many V_ξ
with h(ξ) ≤ n. Let C be a club of α closed under taking these finitely many indices ξ, for all n and all β < α. For α ∈ C we get X_α ⊆ G_n ∪ ⋃{V_ξ : ξ < α, h(ξ) ≤ n} for every n. Given x ∈ cl X_α choose n with x ∉ cl G_n.

**Step 4 (diamond).** ♢_stat applied to the constant system with value T gives functions η_α : α → ω, α ∈ T, such that for every h : ω₁ → ω the set {α ∈ T : h↾α = η_α} is stationary. For α ∈ T let f(α) be the least n with
x_α ∈ cl ⋃{V_β : β < α, η_α(β) ≤ n}, or 0 if there is none. Take h from Step 2 for this f and C from Step 3 for this h. Choose α ∈ T ∩ C with h↾α = η_α. By Step 3 there is such an n, so
x_α ∈ cl ⋃{V_β : β < α, h(β) ≤ f(α)}. This contradicts Step 2. So S is not stationary.

*Conclusion.* There is a club E of limit ordinals α with X_α clopen. The X_α, α ∈ E, increase to X and none is X, so uncountably many of the differences between consecutive members of E are nonempty. They are pairwise disjoint and clopen, and with the first X_α they cover X
(by continuity at limits). Infinitely many disjoint nonempty clopen sets give an infinitely generated H₀, and, as they form a partition into clopen sets, an unbounded continuous real function. ∎

## Hypotheses

The checker's examples: countable paracompactness is needed (K × [0,1] minus the point (∞,1), where K is the one-point compactification of ω₁ copies of (0,1]), meta-Lindelöf is needed (the long line), and so is weak local compactness (the metric hedgehog with 𝔠 spines).
The [submetacompact version](../../../lean/TopologyByExample/Theorems/DiamondCovers/Submeta.lean) also holds under diamond for stationary systems. This proof first uses the [cardinal arithmetic consequence](../../../content/theorems/diamond-stat-implies-gch.md) to find a small open refinement.

## What was used

Only ♢ on stationary subsets of ω₁. Regularity, countable tightness, countable π-character, finitely many orbits and local connectedness were not used.
For regular spaces this kind of result under V = L goes back to W. S. Watson (*Separation in countably paracompact spaces*, Trans. AMS 290, 1985); only secondary descriptions of that paper were seen, not its text.

This note was written by Claude (Anthropic's AI model) and updated by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
