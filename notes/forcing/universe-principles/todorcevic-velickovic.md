# Martin's axiom at ℵ₁ and centred subsets of ccc posets

Source: S. Todorčević, B. Veličković, *Martin's axiom and partitions*, Compositio Math. 63 (1987), 391–408
(read from Numdam). The theorem is their Theorem 3.4. Their proof goes: Theorem 2.5 and Corollary 2.7 (every ccc
poset of size ℵ₁ is σ-centred; Corollary 2.7 is credited there to Fremlin, by another argument), Theorem 1.3 (t > ℵ₁),
Theorem 1.5 (p > ℵ₁, after Rothberger), Theorem 3.1 (Bell: MA for σ-centred posets from p).
The argument below keeps their two posets, simplified, and replaces the steps through t, b and p by one application of
the second poset. Written in our own words; the simplifications (enumerations instead of the function ρ from
the square bracket operation; Lemma 2; the history rule in Lemma 4) were worked out for this project and may well be known.

Smaller = stronger. "Bounded" = has a common lower bound. Centred = every finite subset is bounded.

**Theorem.** Equivalent:
(MA) for every ccc poset and ℵ₁ dense sets there is a filter meeting them;
(P) every uncountable subset of a ccc poset has an uncountable centred subset;
(H) if E is uncountable and 𝒞 is a family of finite subsets of E, closed under subsets, containing the singletons, such that
every uncountable part of 𝒞 has two distinct members whose union is in 𝒞, then some uncountable X ⊆ E has all its finite
subsets in 𝒞.
(P) and (H) may be restricted to size ≤ ℵ₁.

(MA) ⇒ (P) is standard. (P) ⇒ (H): (𝒞, ⊇) is ccc, apply (P) to the singletons.
(H) ⇒ (P): if p_x (x ∈ E) are conditions, let 𝒞 be the finite F ⊆ E with {p_x : x ∈ F} bounded. If 𝒜 ⊆ 𝒞 is uncountable, take
a bound u_F for each F ∈ 𝒜; either two of them coincide or by ccc two are compatible; the union of the two
sets is then in 𝒞.
Assume (H) from now on; it remains to prove (MA). We may take |P| ≤ ℵ₁.

Fix for each β < ω₁ an injection e_β : β → ω, and distinct reals r_β ⊆ ω.

## Lemma 1 (Todorčević–Veličković 2.5, 2.7; Fremlin). A ccc poset P with |P| ≤ ℵ₁ is a union of countably many centred sets.

Let h : P → ω₁ be injective. For finite F ⊆ ω₁ say that β ∈ F is active at n if e_β(α) = n for some α ∈ F, α < β.
For n, s ⊆ n, j ≤ n let V_F(n,s,j) be the set of p ∈ P such that for some β ∈ F active at n, r_β ∩ n = s, h(p) < β and
e_β(h(p)) = j. (Each β gives at most one p.) Let 𝒬 be the set of F such that all V_F(n,s,j) are bounded.
Closed under subsets; contains singletons since nothing is active.

*Amalgamation.* Let F, G ∈ 𝒬 and N be such that
(a) e_β(α) ≤ N for α < β both in F or both in G;
(b) for distinct β, β' ∈ G the sets r_β ∩ N, r_β' ∩ N differ;
(c) if α < β are in F ∪ G, not both in F and not both in G, then β ∈ G and e_β(α) > N;
(d) V_F(n,s,j) ∪ V_G(n,s,j) is bounded for j ≤ n ≤ N.
Then F ∪ G ∈ 𝒬. Indeed if n ≤ N, activity at n in F ∪ G comes from a pair inside F or inside G, by (c), so (d)
applies. If n > N every active β comes from a mixed pair by (a), so β ∈ G; two such β with the same r_β ∩ n are equal by
(b); so V has at most one element.

*Uncountable chain argument.* Let 𝒜 ⊆ 𝒬 be uncountable. Shrink so that one N serves for (a) and (b) for all members; so that 𝒜 is a
Δ-system with root ρ; and, applying (P) once for each of the finitely many triples j ≤ n ≤ N, s ⊆ n to bounds of the
V_F(n,s,j), so that (d) holds for all F, G ∈ 𝒜. Take an infinite countable 𝒟 ⊆ 𝒜 and δ < ω₁ with ⋃𝒟 ⊆ δ.
The sets G \ ρ are disjoint so there is G ∈ 𝒜 \ 𝒟 with (G \ ρ) ∩ δ = ∅. A mixed pair for F ∈ 𝒟, G has one member
in F \ ρ and one in G \ ρ, so the larger is in G. For each β ∈ G at most N+1 ordinals α have e_β(α) ≤ N, and each α is in
F \ ρ for at most one F. So all but finitely many F ∈ 𝒟 satisfy (c). Hence 𝒬 satisfies the hypotheses of (H).

*Use.* Let X ⊆ ω₁ be uncountable with all finite subsets in 𝒬. For j ≤ n and s let C(n,s,j) be the union of V_F(n,s,j) over
finite F ⊆ X. It is centred, since finitely many F ⊆ X have their union in 𝒬 and V is monotone in F. If p ∈ P choose β ∈ X above h(p) and
above infinitely many members of X. Let j = e_β(h(p)). As e_β is injective there is α ∈ X ∩ β with n = e_β(α) ≥ j. So
p ∈ C(n, r_β ∩ n, j). ∎

## Lemma 2 (after 1.3). Let E be uncountable, B_β,i ⊆ ω (β ∈ E, i < ω), such that ⋂_{β∈F} B_β,i ≠ ∅ for all i and finite F ⊆ E.
Then there is an uncountable X ⊆ E such that ⋂_{β∈X} B_β,i ≠ ∅ for all i.

Code: R_β = {⟨i,v⟩ : v ∈ B_β,i} ⊆ ω. A finite S ⊆ E is separated below k if the sets R_β ∩ k (β ∈ S) are distinct. Let 𝒞 be the
set of finite F such that: whenever S ⊆ F is separated below k and i + 2 ≤ |S| there is v with ⟨i,v⟩ < k and
⟨i,v⟩ ∈ R_β for all β ∈ F. Closed under subsets; contains singletons (no i).

*Amalgamation.* Let F, G ∈ 𝒞 have the same traces, {R_β ∩ n : β ∈ F} = {R_β ∩ n : β ∈ G}, where n is such that for all i ≤ 2|F| some
⟨i,v⟩ < n is in all R_β, β ∈ F, and the same for G. Then F ∪ G ∈ 𝒞: let S ⊆ F ∪ G be separated below k, i + 2 ≤ |S|. If k ≤ n replace
members of S by members of F with the same trace on n; the result is separated below k and has size |S|, so F gives ⟨i,v⟩ < k,
which is also in R_β for β ∈ G as traces agree. If k > n then i ≤ 2 max(|F|,|G|), so by the choice of n (for the larger set) some
⟨i,v⟩ < n is in R_β for all β in one of the two sets, hence in the other.
There are countably many pairs (n, set of traces), so an uncountable 𝒜 ⊆ 𝒞 has two members as above.

*Use.* Let X be uncountable (infinite is enough) with all finite subsets in 𝒞; fix i. If {R_β : β ∈ X} has at most i+1 members, the assumption for a finite set
of representatives gives v. Otherwise some S ⊆ X with i+2 members is separated below some k. For each finite F with S ⊆ F ⊆ X there
is ⟨i,v⟩ < k in all R_β, β ∈ F. If no v served for X, choose for each ⟨i,v⟩ < k some β_v ∈ X with ⟨i,v⟩ ∉ R_{β_v}; F = S ∪ {β_v} is a contradiction. ∎

## Lemma 3 (diagonal form). Let A_ξ,i ⊆ ω (ξ ∈ Ξ, i < ω), |Ξ| ≤ ℵ₁, have ⋂_{ξ∈F} A_ξ,i ≠ ∅ for all i, finite F. Then there is φ : ω → ω such
that for every ξ, φ(i) ∈ A_ξ,i for all but finitely many i.

Let h : Ξ → ω₁ be injective, B_β,i = ⋂{A_ξ,i : h(ξ) < β, e_β(h(ξ)) ≤ i}, a finite intersection. Lemma 2 gives X and φ(i) ∈ ⋂_{β∈X} B_β,i.
Given ξ take β ∈ X above h(ξ); then φ(i) ∈ A_ξ,i for i ≥ e_β(h(ξ)). ∎

(This contains both b > ℵ₁ and p > ℵ₁; no transfinite recursion is needed.)

## Lemma 4 (Bell's theorem, direct). Let P = ⋃ C_k with C_k centred, |P| ≤ ℵ₁, and D_ξ (ξ ∈ Ξ, |Ξ| ≤ ℵ₁) dense and open. There is a filter
meeting all D_ξ.

Replacing C_k by {p : p ≥ q for some q ∈ C_k} we may assume the C_k upward closed (closed under weakening). Add to the D_ξ the
dense open sets D_{p,q} = {r : r ≤ p and r ≤ q, or r ⊥ p, or r ⊥ q}. Well-order P.
A state is a finite sequence s = (k_0,…,k_{m-1}). For ξ and s let i(ξ,s) be the least i < m, if any, such that
D_ξ ∩ C_{k_i} ∩ … ∩ C_{k_{m-1}} ≠ ∅, and p_ξ,s the least element of this intersection. Let A_ξ,s be the set of k such that C_k ∩ D_ξ ≠ ∅ and,
if p_ξ,s is defined, p_ξ,s ∈ C_k.
For fixed s, finitely many A_ξ,s have a common member: the defined p_ξ,s are all in C_{k_{m-1}}, so have a common lower bound u; extend u to
u' in the finitely many D_ξ, and take k with u' ∈ C_k.
Enumerate the states with the number of s at least its length. Lemma 3 gives φ; let k_m = φ(k_0,…,k_{m-1}).
Fix ξ. For m ≥ m₀ we have k_m ∈ A_ξ,(k_0..k_{m-1}). So for m > m₀, i_m = i(ξ,(k_0..k_{m-1})) is defined, and as
p_m ∈ C_{k_m}, i_{m+1} ≤ i_m. So i_m = i* from some point; there p_m belongs to the next, smaller, intersection and stays its least element, so p_m
is constant = p. So p ∈ D_ξ and p ∈ C_{k_m} for all large m.
Let L = {p : p ∈ C_{k_m} for all but finitely many m}. L is closed under weakening, meets every D_ξ, and any two members of
L lie in one centred set so are compatible. If p, q ∈ L take r ∈ L ∩ D_{p,q}; r is compatible with p and q, so r ≤ p, q. So L is a filter. ∎

(H) ⇒ (MA): Lemma 1, then Lemma 4 (dense sets are first replaced by their closures under strengthening; the filter is closed under weakening). ∎

## Checks made
- Lemma 1 (c): both directions of a mixed pair considered: α ∈ G \ ρ, β ∈ F \ ρ, α < β is impossible as β < δ ≤ α. Members of ρ form no mixed pairs.
- Lemma 1 (b): only needed for G. N is chosen for all members before the Δ-system.
- Lemma 2, k ≤ n: S may contain elements of both F and G; replacement is injective as members of S have distinct traces on k ≤ n.
- Lemma 3: the intersection is finite because e_β is injective on β.
- Lemma 4: for s empty nothing is defined. i < m makes C_{k_{m-1}} one of the sets, which is what bounds the p_ξ,s.
- Two gaps in the printed paper's shorthand that do not affect it: 3.3 cites "Theorems 1.4 and 3.1", which should be 1.5 and 3.1.

## In a transitive model M of ZFC
All of this is a proof in ZFC, so holds in M. The finite combinatorics (amalgamation, "use" parts, FIP, stabilisation) is about arbitrary types
and is proved once; what must be done in M is: the sets 𝒬, 𝒞, C, φ, L are definable in M, countable pigeonhole, the Δ-system lemma, and (H)^M, which
comes from the small precaliber principle in M (restrict to the members of 𝒞 containing a suitable F₀).
The case M = V gives the theorem itself.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
