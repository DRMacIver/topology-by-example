# Under CH, a space for the βℕ route with five orbits, not coherent

Under CH, see the [Lean results](../../deferred-proofs/beta-cubes.md) for the construction and its marked product. A separate agent checked every claimed property in section 2 by hand.
This neither builds nor excludes [space (b)](README.md). Section 3 is only a heuristic.

## 1. Four triples that had no example

[A single ZFC example](../../../lean/TopologyByExample/OpenProblems/Resolved/CubeBetaTriples.lean)
now gives the first three triples simultaneously. The homogeneous hull uses
finitely supported integer vectors in place of the word tree. Here are the
original constructions for "contains βℕ, pseudoradial" together with:
- *finitely many orbits*: the word tree of a pseudoradial space K containing βℕ. Homogeneous, contains K, and pseudoradial as a quotient of a sum of copies of K. Checked by a separate agent.
- *not an H-space*: product of a pseudoradial space containing βℕ with a finite model of S¹∨S¹ (an H-structure on K×F passes to F). Checked by a separate agent.
- *semiregular*: private extension of such a space. Checked by a separate agent.
- *α₄*: [in Lean](../../../lean/TopologyByExample/OpenProblems/Resolved/BetaNatPseudoradial.lean).

## 2. The space X* under CH

𝔹 = P(ω)/fin. G ⊂ Hom(𝔹, F₂) is the group of finite sums of points of N* = βω ∖ ω, with pointwise convergence. 𝒟 is the set of countable atomless subalgebras of 𝔹.

    X* = T ⊔ S ⊔ R ⊔ Λ ⊔ {e},  T = G,  S = {(n,t) : n ∈ ℤ, t ∈ G},  R = {(n,D,s) : n ∈ ℤ, D ∈ 𝒟, s ∈ G↾D},  Λ = two leaves for each r ∈ R.

Points of T, S and R are read as functions t, t and s, on 𝔹, 𝔹 and D. Write x ⊥ y if x and y differ at some b in both domains, and x ⊂ y if y extends x. The level of (n,·) is n; T is above all levels.
Leaves and e are isolated. The other basic neighbourhoods are as follows, always together with e and the leaves of the listed points of R; F ranges over finite subsets of the domain.
- (n,D,s): all (n,D',s↾D') with F ⊂ D' ⊂ D, and all x of higher level or in T that extend s↾F with x ⊥ s.
- (n,t): itself, all (n,D,t↾D) with F ⊂ D, and all x of higher level or in T that extend t↾F with x ⊥ t.
- t ∈ T, for k ∈ ℤ and φ: ℤ → [𝔹]^{<ω}: all points of T extending t↾F, and all x of level m ≥ k extending t↾F with x ⊥ t, or with x ⊂ t and φ(m) ⊂ dom x.

Properties (CH; checked by hand): contains βℕ, pseudoradial, k₂, α₄, quasi-sober, five orbits, countable-dimensional, semiregular, density at most c, at most 2^c points, countable π-character, Baire, locally connected.
Not coherent: for D ≠ D' and one t ∈ G, some leaves (of points (n+1,E_i,(t+g_i)↾E_i) with g_i ∈ G zero on F_i and nonzero somewhere on D and on D') converge to both (n,D,t↾D) and (n,D',t↾D'), and the least saturated compact sets of these sequences meet in an infinite discrete set together with e.

Proof sketches.
- *Pseudoradial and k₂.* Let A be radially closed, e ∉ A, and let y = (n,t) or t be in cl A. If points x ∈ A with x ⊥ t occur in every relevant neighbourhood, close countable subalgebras under chosen points and witnesses; first countability of R gives (n,D,t↾D) ∈ A for a club of D, a continuous ω₁-chain gives (n,t) ∈ A, and (n,t) → t. Otherwise only x ⊂ t matter, and by the choice of φ infinitely many levels m have every finite F inside some (m,D,t↾D) ∈ A; the same argument gives (m,t) ∈ A. Only maps from ω+1 and ω₁+1 are used.
- *α₄.* R is first countable. Points of R, or leaves, cannot converge to t or (n,t): choose b outside the countable union of their domains. G has no nontrivial convergent sequence: pass to differences with disjoint supports, choose a discrete set of ultrafilters y_k in them with disjoint c_k ∈ y_k missing the rest of the k-th support, and apply Brooks–Jewett. What remains is (m_i,t) → t, which diagonalises.
- *Countable-dimensional.* Each level of R is zero-dimensional, each level of S is discrete, and T, Λ, {e} are zero-dimensional.
- *Quasi-sober.* An irreducible closed set without e or leaves consists of pairwise compatible points.

## 3. Heuristic: why this kind of space is hard to make coherent (not a proof)

For spaces built this way over T = G, with a point (D,s) for every D ∈ 𝒟 and s ∈ G↾D, coherent and quasi-sober seem to force a strict specialisation chain of length ω₁, which a countable-dimensional space cannot have. The successor step of the argument is unproved. This says nothing about other spaces, and does not apply to [the coherent space](coherent-ch.md).

## 4. What this means

If ZFC is consistent, then no ZFC theorem excludes the properties listed in section 2 together, since they hold together under CH. An exclusion of (b) that holds in every model, or that uses only CH, must therefore use `coherent` or a property of the profile not checked for X* (the covering properties, the compact-open homeomorphism group, the remaining coordinates). Exclusions in models where CH fails, such as PFA, are not affected. Coherent is the one property of the profile known to fail for X*. [Another space](coherent-ch.md) is coherent but has infinitely many orbits.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
The formalisation update was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
