# Under CH, a coherent space for the βℕ route, with infinitely many orbits

Under CH, see the [Lean results](../../deferred-proofs/beta-cubes.md) for the construction and its marked product. A separate agent rederived every claim and found the theorem correct after small repairs, which are included. This neither builds nor excludes [space (b)](README.md).

Conventions. ↑x is the intersection of all neighbourhoods of x. *Coherent*: the intersection of two compact saturated sets is compact.

## Construction (CH)

T is a compact zero-dimensional Hausdorff space of weight 𝔠 without nontrivial convergent sequences, containing βℕ, for example T = βℕ. 𝔹 = clop(T), of size 𝔠 = ω₁. View t ∈ T as the function t: 𝔹 → 2 with t(b) = 1 iff t ∈ b.
𝒟 is the set of countably infinite subsets of 𝔹. For a function u with domain contained in 𝔹 let [u] = {t ∈ T : u ⊂ t}, a closed set.

    X = T ⊔ S ⊔ R ⊔ Λ ⊔ {e},  S = ℤ × T,  R = {(n,D,s) : n ∈ ℤ, D ∈ 𝒟, s = t↾D for some t ∈ T},  Λ = two leaves for each point of R.

A set O is open iff O is empty or O ∩ (T ∪ S ∪ R) = ∅, or e ∈ O and:

1. O ∩ T is open in T;
2. if (n,t) ∈ O then t ∈ O; if (n,D,s) ∈ O then [s] ⊂ O and the two leaves of (n,D,s) are in O;
3. for every t ∈ O ∩ T there are an open V ∋ t in T and k ∈ ℤ with {n : n ≥ k} × V ⊂ O;
4. if (n,D,s) ∈ O there is a finite F ⊂ D with (n,D',s↾D') ∈ O for all D' ∈ 𝒟 with F ⊂ D' ⊂ D;
5. if (n,t) ∈ O there is a finite F ⊂ 𝔹 with (n,D,t↾D) ∈ O for all D ∈ 𝒟 with F ⊂ D.

So subsets of Λ ∪ {e} are open, and a nonempty open set that meets T ∪ S ∪ R contains e.

## Claims (CH)

X contains T (so βℕ) as a subspace, and is pseudoradial, k₂, α₄, coherent, countable-dimensional, of density at most 𝔠. It is also quasi-sober, semiregular, locally connected, Baire and of countable π-character (last section; a second agent checked these proofs). The covering properties, the compact-open homeomorphism group and the other coordinates of the profile were not examined.

**Tools.** (i) For b ∈ 𝔹 the set O_b = b ∪ ℤ×b ∪ {(n,D,s) : [s] ⊂ b} ∪ Λ ∪ {e} is open. (If [s] ⊂ b then [s↾F] ⊂ b for a finite F, by compactness.)
(ii) Call Θ ⊂ R *thin* if R ∖ Θ satisfies 4 and every (n,t) has a finite F with (n,D,t↾D) ∉ Θ whenever F ⊂ D. Then X ∖ Θ is open (leaves may be kept or, for points of Θ, removed). For a countable Q ⊂ 𝔹 the set of all (n,D,s) with D ⊂ Q is thin apart from condition 4 at the points outside it, which also holds:
if D ⊄ Q take F containing a point of D ∖ Q.
(iii) For any k and any y, the set of all points of S and R of level < k can be removed from an open set, except y and the points of R of the level of y.

**Subspace T.** By 1 and (i).

**Convergence.** These maps are continuous: t_i → (n,D,s), and (n_i,t_i) → (n,D,s) with n_i → ∞, if t_i(b) → s(b) for each b ∈ D (compactness of [s], with 1 to 3); (n,t) → t as n → ∞; (n,D_i,s↾D_i) → (n,D,s) if D_i ⊂ D and each point of D is in almost all D_i;
the map ω₁+1 → X, ξ ↦ (n,D_ξ,t↾D_ξ), ω₁ ↦ (n,t), for a continuous increasing chain D_ξ with union 𝔹. Constant sequences t → (n,t), t → (n,D,s) for t ∈ [s], and leaf → its point.

**Pseudoradial and k₂.** Let A be closed under limits of all these maps (and of constant sequences). Then O = X ∖ A is open. If e ∈ A then A ⊃ T ∪ S ∪ R and O ⊂ Λ. Let e ∉ A.
- 1: let q ∈ cl(A ∩ T). For every n and D some sequence in A ∩ T converges to q on D, so (n,D,q↾D) ∈ A. The ω₁-chain gives (n,q) ∈ A for all n, and so q ∈ A.
- 2: constant sequences.
- 3: suppose it fails at t ∉ A. As A ∩ T is closed, take a clopen b ∋ t missing A. There are (n_i,t_i) ∈ A with t_i ∈ b and n_i → ∞. Let q = lim t_i along a nonprincipal ultrafilter. For each D a subsequence converges to q on D, so (m,D,q↾D) ∈ A for all m and D. As before q ∈ A ∩ b, a contradiction.
- 4: (n,D,s) with D_F ⊃ F, (n,D_F,s↾D_F) ∈ A for all finite F ⊂ D: exhaust D by finite sets.
- 5: if for every finite F some D ⊃ F has (n,D,t↾D) ∈ A, then closing off gives a club of D ∈ 𝒟 for which this holds with D_F ⊂ D for all finite F ⊂ D. So (n,D,t↾D) ∈ A for a club of D, and (n,t) ∈ A.

**α₄.** Let Z be a countably infinite set converging to y ∉ Λ ∪ {e}. Leaves behave like their points of R.
- y = t or (n,t): Z ∩ R is finite by (ii). If infinitely many z ∈ Z are in T or have the form (n_i,t_i), then by O_b and (iii) n_i → ∞ and the t_i converge to t, so t_i = t for almost all i. So Z is almost contained in ℤ×{t}, with levels tending to ∞, and any such set converges.
- y = (n,D,s): points of R of level ≠ n occur finitely often: otherwise a countable set of them is contained in a thin set at levels ≠ n. The other points of Z converge in the sense listed above, and these conditions have countable character, so they diagonalise.

**Coherent.** ↑(n,t) = {(n,t),t,e}, ↑t = {t,e}, ↑(n,D,s) = {(n,D,s), its leaves, e} ∪ [s]. Let C be compact and saturated.
- The points of R in C, and those with a leaf in C, lie in finitely many levels: let Θ ⊂ R have at most one point in each level. Every subset of Θ is thin. For 4 at (n,D,s) ∉ Θ, where Θ has (n,D',s') in level n: if D' ⊊ D take F meeting D ∖ D', otherwise nothing is needed. At (n,t) take F = {b} with b ∉ D'.
  So every point of X has a neighbourhood that meets Θ and its leaves in a finite set, and an infinite such Θ cannot lie in C (nor can leaves of its points).
- S ∩ C has finitely many points in each level, since the points {n}×T can be removed from any open set at points not among them. Only finitely many negative levels occur.

Let C, C' be compact saturated and 𝒰 a nonprincipal ultrafilter on C ∩ C'. It has limits x ∈ C and x' ∈ C'.
- T ∈ 𝒰: let q be the limit in T. Every b ⊃ K_x (K_x = [s], {t} or {t}) is in 𝒰 by O_b, so q ∈ K_x ⊂ ↑x ⊂ C. In the same way q ∈ C', and 𝒰 → q.
- S ∈ 𝒰: the levels tend to ∞. Let q be the limit of the T-coordinates. As before q ∈ C ∩ C', and 𝒰 → q by 3.
- 𝒰 contains R or Λ (use the points whose leaves they are): one level n is in 𝒰. Limits outside level n are impossible by (iii). A level, with 4 and 5, is Hausdorff, so x = x'.

**Countable-dimensional.** T, each {n}×T (discrete), each {n}×𝒟-part of R, Λ and {e} are zero-dimensional. For R: {(n,D',s↾D') : F ⊂ D' ⊂ D} is clopen in level n.

**Density.** Λ ∪ {e} is dense and has size at most |𝒟|·𝔠 = 𝔠.

## What fails, and why

For T = βℕ or ℕ*, X has infinitely many orbits. T is the set of non-isolated points of X whose singleton is not closed, so homeomorphisms of X preserve T, and T has infinitely many orbits (Frolík). A compact T with finitely many orbits would be close to
Rudin's question about homogeneous compact spaces without convergent sequences. We recall that this is open, but have not looked it up.

Can T be noncompact? The proof of coherence uses only that the sets [s] are compact. The rest also needs that the sets [s↾F] form a neighbourhood base of [s], and step 3 needs another argument. For the group G in [the note on five orbits](five-orbits-ch.md) the sets [s] are not compact, and coherence fails.
All translates of one compact piece of G are too many: density at most 𝔠 allows only 𝔠 sets here. So one would need a homogeneous T and a family of at most 𝔠 compact sets that homeomorphisms preserve, with finitely many orbits on the points of R. None was found, and there is no proof that none exists.

So under CH each condition can be met without the other: X* in [that note](five-orbits-ch.md) has five orbits and is not coherent, and X here is coherent and has infinitely many orbits. An exclusion of (b) that works under CH must use coherence and the finite number of orbits together, or a coordinate not examined in the two notes.
The heuristic in section 3 of that note, that coherence forces an uncountable specialisation chain, does not apply here.

## ZFC

Uncountable D makes α₄ fail at (n,D,s) when |D| ≥ 𝔟, and without CH countable D do not reach (n,t) by one chain. If 𝔠 > ω₁, a level of R is radially closed and has every (n,t) in its closure. So the construction is for CH only.

## The other properties

- *Quasi-sober.* Let J be irreducible and closed. If e ∈ J then J = cl{e}; if J has a leaf, J is its closure. Otherwise the sets O_b and O_{T∖b} meet only in Λ ∪ {e}, so J has at most one point t in T, and then J = cl{t}. If J misses T, it lies in one level, which is Hausdorff, so J is a point.
- *Semiregular.* Let W ∋ x be open. Choose a clopen b in W ∩ T containing the T-part of ↑x, and k above the level of x with {m ≥ k}×b ⊂ W. Let V consist of e, b, {m ≥ k}×b, the points of R in W of level at least k with [s'] ⊂ b, the part near x of its own level inside W and over b, and the leaves of these points of R. Then V is regular open, since 3 and 5 recover its T- and S-parts from its leaves.
- *Locally connected.* From an open W ∋ e remove the leaves whose point of R is not in W. The result is open and connected.
- *Baire, countable π-character.* Λ ∪ {e} is a dense set of isolated points, and e is in every neighbourhood of every point that is not a leaf.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
The formalisation update was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
