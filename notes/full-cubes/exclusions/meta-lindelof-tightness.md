# V = L: the same with countable tightness

The informal proof of 2026-12-22 has a [formal counterpart](../../../lean/TopologyByExample/Theorems/DiamondCovers/Tight.lean) using the stationary obstruction for discrete families. See also the [exposition under diamond for stationary systems](../../../content/theorems/diamond-stat-countable-tightness-meta-lindelof.md). A separate agent rederived every step and found it correct.
A [companion result](meta-lindelof-pi-character.md) has countable pi-character in place of countable tightness. A quick search (three queries, summaries only) did not turn up either statement. Nearby work: S. Watson, *Separation in countably paracompact spaces*, Trans. AMS 290 (1985), https://www.ams.org/tran/1985-290-02/S0002-9947-1985-0792831-X/

**Theorem.** Assume ◇(E) for every stationary E ⊂ ω₁ (true if V = L). Let X be countably paracompact, submetacompact and countably tight, with density at most c. Then X is meta-Lindelöf.
No separation axiom, local compactness or symmetry is used.

**Consequence.** V = L is consistent if ZFC is. So ZFC does not prove that a space with these hypotheses exists that is not meta-Lindelöf.
The same holds for every set of properties containing countably-paracompact, submetacompact, countable-tightness, density-at-most-c and meta-lindelof.

"Discrete family" means that every point of X has a neighbourhood meeting at most one member. ◇ gives CH, so X has a dense set D with |D| ≤ ω₁.

## Two facts

(1) *If (C_n), n < ω, is a discrete family of closed sets in a countably paracompact space, there is a locally finite family of open V_n ⊃ C_n.*
Take a locally finite open refinement 𝒢 of the cover {X ∖ ⋃_{m≠n} C_m : n < ω}, and V_n = ⋃{G ∈ 𝒢 : G ∩ C_n ≠ ∅}. Each G meets at most one C_n.

(2) *Let 𝒱 be an open cover, and X_k the set of points in at most k members of 𝒱. X_k is closed. If F ⊂ X_k ∖ X_{k−1} is closed in X, then the sets F_s = F ∩ ⋂s, for s ⊂ 𝒱 with |s| = k, form a discrete family of closed sets with union F.*
They are disjoint and relatively open in F, and cover F.

## Step 1. Closed separable subspaces are Lindelöf (CH)

Let L be a closed subspace with a countable dense set S. L is countably paracompact and submetacompact. Suppose first that L has a discrete family of nonempty closed sets of size ω₁. Choose a point x_α in the α-th one. The sets cl{x_α} form a discrete family.
List all sequences (A_n) of subsets of S as (A^α), α < ω₁. Choose f: ω₁ → ω with f(α) ∉ {n : x_α ∈ cl A^α_n} whenever that set is finite. By (1) for C_n = ⋃{cl{x_α} : f(α) = n} there are locally finite open V_n in L with x_α ∈ V_{f(α)}.
Take α with A^α = (V_n ∩ S)_n. As the V_n are locally finite, {n : x_α ∈ cl V_n} is finite. But x_α ∈ V_{f(α)} and S is dense, so x_α ∈ cl(V_{f(α)} ∩ S) = cl A^α_{f(α)}, a contradiction.

So discrete families of nonempty closed sets in L are countable. Let 𝒰 be an open cover of L and (𝒱_n) as in the definition of submetacompact. For each n, by induction on k, the set X_{n,k} of points in at most k members of 𝒱_n is covered by a countable 𝒱' ⊂ 𝒱_n:
if 𝒱' does so for k − 1, apply (2) to F = X_{n,k} ∖ ⋃𝒱'. As L is the union of the X_{n,k}, it is Lindelöf.

## Step 2. Elementary submodels

If D is countable, X is Lindelöf by Step 1. Let D = {d_ξ : ξ < ω₁} and let 𝒰 be an open cover of X. Take a chain (M_δ), δ < ω₁, with M_δ ∈ M_{δ+1} and unions at limits, of countable elementary submodels of a large H(θ) containing X, 𝒰 and the enumeration of D. For a club of δ we have M_δ ∩ ω₁ = δ; use only these. Put

    D_δ = {d_ξ : ξ < δ},   L_δ = cl D_δ,   O_δ = ⋃(𝒰 ∩ M_δ).

- X = ⋃ L_δ, by countable tightness.
- L_ε ⊂ O_δ for ε < δ, by Step 1 and elementarity. So the O_δ cover X, and we may replace 𝒰 by its subcover ⋃_δ (𝒰 ∩ M_δ).
- O_δ is the union of the earlier O_ε if δ is a limit of indices.

Let B_δ = L_δ ∖ O_δ and E = {δ : B_δ ≠ ∅}.

**Claim A.** *Let Y ⊂ X be closed and C a club of these indices with B_δ ∩ Y = ∅ for δ ∈ C. Let δ⁺ be the next element of C after δ, and let 𝒲 consist of the members of 𝒰 ∩ M_{min C} and all U ∖ L_δ with δ ∈ C, U ∈ 𝒰 ∩ M_{δ⁺}. Then 𝒲 is a point-countable open family covering Y,
and if δ ∈ C, x ∈ B_δ, then x ∉ ⋃𝒲.*

*Proof.* Let y ∈ Y, and take the least γ ∈ C with y ∈ O_γ. It is not a limit of C. If γ = δ⁺, then y ∉ O_δ, so y ∉ L_δ because B_δ ∩ Y = ∅, and y is in some U ∖ L_δ. Point-countable: a point of L_ε is in U ∖ L_δ only for δ < ε.
Last, let x ∈ B_δ and x ∈ U ∖ L_ε, with U ∈ M_{ε⁺}. If ε ≥ δ, then x ∈ L_δ ⊂ L_ε. If ε < δ, then ε⁺ ≤ δ and x ∈ U ⊂ O_δ. Both are impossible. Members of M_{min C} are inside O_δ too. ∎

If E is not stationary, Claim A with Y = X gives a point-countable open refinement of 𝒰, as wanted.

## Step 3. E is not stationary

Suppose it is. Let (𝒱_n) be a sequence for 𝒰 as in the definition of submetacompact, and X_{n,k} as above. Every point of X is in X_{n,k} for some n, k. So for some n and k the set of δ with B_δ ∩ (X_{n,k} ∖ X_{n,k−1}) ≠ ∅ is stationary. Take such a pair with k least. Then a club C has B_δ ∩ X_{n,k−1} = ∅ for δ ∈ C.
Take 𝒲 from Claim A for Y = X_{n,k−1}, and F = X_{n,k} ∖ ⋃𝒲, a closed set inside X_{n,k} ∖ X_{n,k−1}. For stationarily many δ ∈ C choose x_δ ∈ B_δ ∩ X_{n,k}. Then x_δ ∈ F by Claim A.

Let s_δ be the set of the k members of 𝒱_n containing x_δ. *Each s is s_δ for only countably many δ:* a member of s lies in some U ∈ 𝒰, and U ∈ M_γ for some γ. If δ ≥ γ, then x_δ ∉ O_δ ⊃ U. So for a club of δ no earlier index has the same s, and there is a
stationary E' on which the s_δ are distinct. By (2) the sets cl{x_δ}, δ ∈ E', form a discrete family.

Use ◇(E') to get (A^δ), δ ∈ E', with A^δ = (A^δ_n) a sequence of subsets of D_δ, such that for each sequence (A_n) of subsets of D there is δ ∈ E' with A^δ_n = A_n ∩ D_δ for all n. Choose f: E' → ω with f(δ) ∉ {n : x_δ ∈ cl A^δ_n} whenever that set is finite.
By (1) there are locally finite open V_n in X with x_δ ∈ V_{f(δ)}. Take δ ∈ E' with A^δ_n = V_n ∩ D_δ for all n. By local finiteness {n : x_δ ∈ cl A^δ_n} is finite. But x_δ ∈ L_δ = cl D_δ and V_{f(δ)} is a neighbourhood of x_δ, so x_δ ∈ cl(V_{f(δ)} ∩ D_δ), a contradiction. ∎

This note was written by Claude (Anthropic's AI model) and updated by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
