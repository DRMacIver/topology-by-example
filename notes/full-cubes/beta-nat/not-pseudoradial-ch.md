# The space that is not pseudoradial, under CH: a criterion and a partial exclusion

Status: paper proofs, 2026-12-22, not in Lean. **[Space (a)](README.md) is still undecided when 𝔟 ≤ 𝔰.** Section 1 was checked by a separate agent and its repairs are included.
The theorem of section 2 was found by that agent and its proof was read through once more here; no third party has checked it. It uses a theorem of Shapirovskii, quoted and not proved. It may well be known.

Space (a) must not be pseudoradial, must have no copy of βℕ, and must have the [neutral value](README.md) elsewhere. [Another note](not-pseudoradial.md) gives it when 𝔰 < 𝔟.

## 1. A criterion (ZFC)

Let K be an infinite compact zero-dimensional Hausdorff space, and ℬ an infinite family of at most c clopen sets that separates points, is closed under complements, and does not contain ∅ or K. Let a group Γ of homeomorphisms of K preserve ℬ and have finitely many orbits on K and on ℬ. If

1. K is α₄, 2. K is not pseudoradial, 3. K has no copy of βℕ,

then space (a) exists: P = product(open-extension(Y), marked-sign-triples), with Y = Y(K) as follows.

Y = ℬ ⊔ {e} ⊔ {c_l : l ∈ ℬ} ⊔ {∅} ⊔ K. Points l and e are isolated. The least neighbourhood of c_l is {c_l, l, e}. For finite G ⊂ ℬ let N(G) contain e, ∅, all l and c_l with l ∉ G, and the points of K in no member of G.
The N(G) are the basic neighbourhoods of ∅, and those with x ∉ ⋃G are the basic neighbourhoods of x ∈ K.

The argument for 2^J in [that note](not-pseudoradial.md) carries over: x ↦ {l : x ∈ l} embeds K as a closed subset of P(ℬ), and as ℬ is closed under complements, K keeps its topology in Y and is closed in Y. The points that need care:

- *α₄.* Let S_n → y. Points l, e, c_l have finite neighbourhoods, so y ∈ K ∪ {∅}. Shrink each S_n to one kind of point; one kind occurs for infinitely many n. For points l or c_l choose distinct ones: every injective sequence of them converges to y. For points of K use α₄ of K if y ∈ K.
  If y = ∅ this kind does not occur: S_n would meet every member of ℬ finitely often, but two complementary members cover K.
- *βℕ.* Let Q ⊂ P be a copy of βℕ and B* a nonempty clopen subset of N* in one class of topologically indistinguishable points of the finite factor (finitely many locally closed sets cover Q ∖ N, leaving out the row of the added point). B* projects homeomorphically into Y. Its points are not isolated, so they are in K ∪ {∅}, and
  as ∅ is in every neighbourhood of every point of K, they are all in K. So K contains a copy of N*, and hence of βℕ.

## 2. A partial exclusion under CH

**Shapirovskii's theorem** (quoted). For uncountable κ, a compact Hausdorff X maps onto [0,1]^κ iff some nonempty closed F ⊂ X has π-character at least κ in F at each of its points.

**Theorem (CH).** Let K be compact Hausdorff, of weight at most c, with no copy of βℕ and at most c orbits under homeomorphisms. Let S be the set of points of countable π-character in K. Then

1. |S| ≤ c;
2. S meets every nonempty G_δ of K, so S is dense;
3. if K is not pseudoradial, then S ≠ K; so K is neither homogeneous nor countably tight;
4. if K is not pseudoradial, no countable subset of S is dense in K; so K is not hereditarily separable.

*Every nonempty closed F ⊂ K has a point of countable π-character in F.* Otherwise F maps onto [0,1]^{ω₁} = [0,1]^c, which contains βℕ. So a closed subset of K maps onto βℕ, and an irreducible restriction of that map is a homeomorphism, as βℕ is extremally disconnected.

*1.* Let p ∈ S have a countable π-base 𝒰, and let 𝒱 be a base of size at most c. For x = h_x(p) choose f_x: 𝒰 → 𝒱 ∖ {∅} with f_x(U) ⊂ h_x[U]. If x ≠ y, take disjoint neighbourhoods W, W' of them. Some U ∈ 𝒰 is in h_x⁻¹W ∩ h_y⁻¹W', and then f_x(U) ∩ f_y(U) = ∅. So the orbit has at most c^ω = c points.

*2.* Let H = ⋂ U_n be nonempty and closed, with U_n open and cl U_{n+1} ⊂ U_n. Let y ∈ H have a countable π-base (V_k) in H. Choose W_k open in K, meeting H, with H ∩ cl W_k ⊂ V_k. If O is an open neighbourhood of y, some V_k ⊂ O, and by compactness cl W_k ∩ cl U_n ⊂ O for some n.
So the sets W_k ∩ U_n form a countable π-base at y in K.

*(∗) A sequence in a compact Hausdorff space without convergent subsequences has at least 2^{ω₁} cluster points.* Build infinite A_s ⊂ ω, s ∈ 2^{<ω₁}, decreasing modulo finite sets, such that A_{s0} and A_{s1} have disjoint sets of cluster points. Each branch gives a cluster point by compactness.

*3.* If S = K then |K| ≤ c < 2^{ω₁}, so K is sequentially compact by (∗). Under CH such a space of weight at most c is pseudoradial ([in Lean](../../../content/theorems/ch-small-weight-sequentially-compact-pseudoradial.md)). A countably tight compact space has S = K, also by Shapirovskii.

*4.* Let D ⊂ S be countable. A point h(p) of cl D is determined by its neighbourhood trace on D, hence by the representative p of its orbit and the injection h⁻¹|D: D → S. So |cl D| ≤ c, and cl D is sequentially compact by (∗). If D is dense, K is pseudoradial as in 3. ∎

*Beyond CH.* If 𝔱 = c, the same argument should show that an infinite homogeneous compact Hausdorff space of weight at most c without a copy of βℕ is sequentially compact. This was only sketched.

## 3. What a K for the criterion must look like under CH

- It has a G_δ-dense set S of at most c points of countable π-character, and an orbit with more than c points, all of uncountable π-character. So it has at least two orbits.
- A sequence without convergent subsequences has almost all its terms in orbits with more than c points (item 1 at the end of [that note](not-pseudoradial.md)).
- Let P_i be sets with nonempty interior such that each clopen set cuts only finitely many of them. Then no sequence d_i ∈ P_i is bad: take d'_i ∈ P_i in small orbits; when a subsequence of (d'_i) converges, the same subsequence of (d_i) converges to the same limit.
- It is not a topological group: a compact group of weight ω₁ contains a copy of 2^{ω₁}, which under CH contains βℕ. (Quoted from memory.)
- If it exists it is a nonhomogeneous space, so Rudin's problem on homogeneous compact spaces does not bear on it directly.

**The shape itself is possible (ZFC).** Let T = 2^{<ω₁} be the full binary tree. Let W consist of the branches x ∈ 2^{ω₁} and the cuts at p ∈ 2^α, α < ω₁ a limit; a cut lies in the cones of all p|β, β < α, and in no cone of a node at level α. Take the cones and their complements as subbase. Then W is compact and zero-dimensional, has weight c and
2^{ω₁} points, all its nonempty clopen sets are homeomorphic, it has exactly two orbits (cuts and branches), and it is α₄. The checker proved all of this. But W is radial, so it is not an example. What is missing is the same shape with a sequence that has no convergent subsequence.

## Assessment

There is neither an exclusion nor a construction when there are two or more orbits. An exclusion under CH would have to use α₄ or the finite number of orbits more strongly: the theorem above uses neither α₄ nor zero-dimensionality.
Even a full exclusion of such K would not exclude space (a), which need not have the form P above.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
