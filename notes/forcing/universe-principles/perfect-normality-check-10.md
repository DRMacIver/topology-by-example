# Report on perfect-normality-10.md, part 1: theorem 2.1, theorem 2.2, corollary 2.3

Independent reading. Nothing was compiled; the only file written is this one. "Read" means the source file or the note was read here;
"from memory" means a published fact that was not looked up. Part 2 (sections 3 and 4) has not been read critically.

## 1. Errors and repairs first

1. **2.2 is not proved as stated when the surviving tree T is not in W.** The statement allows a Souslin tree that exists only in W[b]. The proof says that
   s' in S_γ determines the topology of Y_{γ+ω}. That topology depends on the levels of T up to γ, and a node of height γ need not decide them. A node
   that does decide them may already have decided b(γ), and then nothing is left to choose. For T in W the proof is right. Repair in section 4:
   it covers every pruned Souslin tree S and every T in W[b]. For an arbitrary poset without new countable sets, assume T∈W.
2. **2.3(b), wording.** `RemovesQSets` is a structure of equivalences and implications between two models (`Forcing/SouslinExtension/Profile.lean`, read). It does not say that N is
   a forcing extension of M, so it cannot by itself give ~N. What is true: the extensions built in `SouslinPairIn.exists_extension` and in
   `TreeNormality/Extension.lean` force with S while T∈M survives, so 2.2 applies to them with T in the ground model.
3. **2.2, small.** The fixed rule must be an element of W, and S must be pruned (every node has extensions at all levels). "Splitting nodes on all levels" alone does not
   say that splitting nodes occur above every node; for a pruned Souslin tree they do, since a cone without them would be an uncountable chain.
4. **2.1: no error.** Its proof can be made shorter: the stationary form of the guess is not needed (section 3).

| Result | Verdict |
|---|---|
| Lemma (weak diamond from 2^ℵ0<2^ℵ1), the written proof | CORRECT |
| 2.1 | CORRECT |
| 2.2 with T∈W | CORRECT |
| 2.2 with T∈W[b] | CORRECT AFTER REPAIR for S a pruned Souslin tree (section 4); GAP for other posets |
| "Every Souslin tree S ... has this property" | CORRECT for pruned S |
| 2.3(a) | CORRECT (2.1) |
| 2.3(b) | CORRECT AFTER REPAIR (item 2: say "the extensions built by the library") |
| 2.3(c) | CORRECT |

## 2. Search for a contradiction: none found

A contradiction would be a model with 2^ℵ0<2^ℵ1, a Souslin tree, and N.
* MA(ℵ1) gives N (Weiss; seen in a search summary), and t>ℵ1 gives N (library). Both give 2^ℵ0=2^ℵ1 (from memory). No conflict.
* PFA(S)[S] gives compactness of countably compact regular spaces with closed sets G_δ (Dow and Tall, arXiv 1607.04368, search summary only). There
  2^ℵ0=2^ℵ1 and there is no Souslin tree (from memory). No conflict.
* Eisworth, Nyikos and Shelah, "Gently killing S-spaces" (abstract, in a search summary): 2^ℵ0<2^ℵ1 and no locally compact first countable S-space. A Souslin
  tree gives such an S-space by theorem S(a), which is compiled (`existsSubOstaszewskiSpace_of_binarySouslinTree`). So this model has no Souslin tree. No conflict.
* CH with N (from memory: work of Eisworth and Nyikos) needs Souslin's hypothesis already by S(b), which is compiled.
* Values file (script over `values-perfect-normality.yaml`): no entry has X and ~O at all; each entry with N and ~O has ~X. The entries with X and N ("gently-...-power") have O.
* The proof does not prove too much. Without the tree the space need not have co-countable closures of uncountable sets, so perfect normality is lost. With t>ℵ1 the guess
  is missing, since 2^ℵ0=2^ℵ1.

Two web queries, no statement of 2.1 seen. Nothing is claimed here about novelty.

## 3. Theorem 2.1, step by step

*The spaces.* Y_η is the set of points of level <η. For η=γ+ω the W_n, O^0, O^1 are chosen by a choice function from the topology of Y_η and the tree. O^0 and O^1 exist since
the blocks of level γ are countably many infinite sets and each W_n has at most one point of level γ. The Q_l, l>=1, partition O^{1-i}. So the Q_l cover Y_η, are clopen and not compact,
and each meets each block of level γ in an infinite set. That is all S(a) uses at levels γ+ω (read: part 1, section 7; `perfect-normality-check-3.md`, section 3).
*Dependence.* The points added over Y_{γ'+ω} have level γ'+ω and use g(γ'). Points of level <=γ use g(γ') with γ'+ω<=γ, so γ'<γ. Hence Y_{γ+ω} depends only on g|γ. Correct.
*Catching.* If g(γ)=0, then B∩O^0 is infinite. If g(γ)=1, then B∩O^0 is finite and B∩O^1 is infinite. In both cases B meets the compact set Q_0∪{t_0} in an infinite set. Correct; B need not be closed discrete.
*Circularity.* F is fixed before g: F(f|δ) decodes a pair (h,B∩δ) from f|δ and uses the space given by h, not by the final g. The lemma gives one g for all f. Then f codes (g,B). Correct.
*Perfect normality.* As in S(b): a closed set is countable, hence compact, hence a G_δ, or co-countable. Correct.

*The lemma, as written.*
* The negation gives, for each g, some f and a club on which F(f|δ)≠g(δ). Passing to 1-F gives equality. Correct.
* Countably many coordinates: g=(g_n), f=(f_n), intersect the clubs. Correct.
* g_n(δ) codes a countable ordinal and countable sequences of reals, so one real suffices. Correct.
* For δ∈C, f_{n+1}|δ gives g_n(δ) because δ∈C_{n+1}. The ν_n(δ) do not decrease, since the C_n decrease. For each m, ν_n(δ)∈C_m for n>=m, so the supremum δ' is in C, and δ'>δ. Each f_i|δ' is the union of the f_i|ν_n(δ), n>=i. Correct.
* Limits of the recursion are in C, the recursion runs through ω1 steps, and it depends only on F' and the coding. Correct.
* The count: at most ℵ1·(2^ℵ0)^ℵ0=2^ℵ0 data and 2^ℵ1 functions f_0. Correct.

**A shorter lemma that is enough.** 2.1 uses the guess only once for each B, at some level above B. So clubs are not needed.

**Lemma W.** *Let 2^ℵ0<2^ℵ1 and let A be a set with 2<=|A|<=2^ℵ0. For δ<ω1 let F(δ,·):A^{ω1}→2 be such that F(δ,f) depends only on f|δ. Then there is g:ω1→2 such that for all f:ω1→A and b<ω1 there is δ>b with F(δ,f)=g(δ).*
Proof. Suppose not. Fix an injection e:A→2^ω. For h:ω1→A and k<ω apply the failure to g(δ)=1-e(h(δ))(k). This gives f:ω1→A and b<ω1 with F(δ,f)=e(h(δ))(k) for all δ>b.
Given f_∅:ω1→A, define f_s and b_s for finite sequences s of integers: f_{s⌢k}, b_{s⌢k} come from h=f_s and k. Let b be the supremum of all b_s.
Let δ>b and let all f_s|δ be known. Then all numbers F(δ,f_{s⌢k})=e(f_s(δ))(k) are known, and so are all f_s(δ), as e is injective. By induction on δ, the ordinal b and the family of restrictions
f_s|[0,b] determine all f_s, in particular f_∅. There are at most ℵ1·2^ℵ0=2^ℵ0 such data, but |A^{ω1}|=2^ℵ1. Contradiction. QED

## 4. Theorem 2.2 with T in W[b]

Let S⊆2^{<ω1} be a pruned Souslin tree of W, b its generic branch, T a Souslin tree of W[b] with ordinals as nodes. S adds no countable sets, so ω1 is kept and every countable
piece of T is in W. Fix the rule in W, as a function on countable data. In W[b] define ρ(γ), γ a limit, by recursion: the least ρ>=γ, larger than all ρ(β), β<γ, such that b|ρ is a splitting node of S and decides the part of T
of level <=γ+ω. It exists: some node of b decides that part, and the splitting nodes are dense, so they are cofinal in b. Whether ρ(γ)=ρ depends only on b|ρ. Put g(γ)=b(ρ(γ)). Then b|ρ(γ)
determines g|γ and the topology of Y_{γ+ω}.
Let s∈S force that B is an infinite countable set of points. Extend s so that it decides B and a bound for the levels of its points. Take a limit γ above this bound and above the length of s.
Extend s to a node that decides ρ(γ), say as ρ, and has length >ρ. Let s' be its restriction to ρ. As ρ>=γ, s' extends s. It is a splitting node and forces ρ(γ)=ρ. It determines O^0 and O^1, and one of them, O^i, meets B in
an infinite set. The extension s'⌢i forces g(γ)=i, so B is caught. By density X_g is countably compact in W[b]. QED

*T∈W, any poset without new countable sets:* the written proof works. Y_{γ+ω} depends only on b|γ, a condition s' deciding b|γ fixes O^0 and O^1, and both values of b(γ) are possible below s'.

## 5. Corollary 2.3(c)

The poset adds no function on ω1, so it adds no subset of X_g and keeps ω1. The topology, its closed sets and its countable sets are the same, so perfect normality, countable compactness and noncompactness are kept. The Souslin tree also stays Souslin. Correct.

## 6. Pieces of the library for 2.1 (all read)

*Available.*
* `X_iff : X ↔ 𝔠 < 2 ^ ℵ₁`, `O_iff : O ↔ ¬SuslinLine.ExistsBinarySouslinTree` (`UniverseProperties/Translations.lean`), `N_iff_catalogue` (`Definitions.lean`), `op4864_of_exists` (`Resolved/SubOstaszewski/Catalogue.lean`). They reduce the rule to
  `ExistsCountablyCompactSubOstaszewskiSpace` from `𝔠 < 2 ^ ℵ₁` and `ExistsBinarySouslinTree`.
* `Theorems/SubOstaszewski/{System,Stage,TreeStage,Tree,Space}.lean`: the whole of S(a) and S(b). `isDenseSystem` works for any system that satisfies `IsTreeStage`. `T.place` gives each node the pair (height, number).
* `exists_split` already gives a set `a` such that `a` and its complement both meet the required sets. In `exists_isTreeStage` the choice of `a` at a level that is not a limit is symmetric in `a` and its complement: `ha` is symmetric, the tail clause is void, the separation clause holds for each `a`.
  So `a` and `aᶜ` are O^0 and O^1. `splitRow_acc` gives the catching (it is private).

*Not available.* No proof of the weak diamond from a cardinal hypothesis. `StationaryPrediction.lean` and `InternalForms/WeakDiamond.lean` take the weak diamond on all stationary sets as a hypothesis or translate it (the principle `WS`), which is a stronger principle.
`UniformisingTower*` and `LindelofCones/Uniformisation.lean` concern uniformisation of towers and ladders and do not help.

*Plan for Lean.*
1. Lemma W, for `OmegaOne`. Recursion over `List ℕ`, induction on δ, one cardinal count. No clubs.
2. A two-row version of `exists_isTreeStage` at levels that are not limits: rows R₀, R₁, each an `IsTreeStage` for the empty list, such that every infinite B⊆Iio d has an accumulation point below d, or meets all R₀ n in infinite sets, or all R₁ n.
3. `exists_isSystem` with a parameter g:OmegaOne→Bool: at a node d of level succ γ use R_{g γ}. By induction, the rows at levels <=γ depend only on g|γ (a limit level does not use g).
4. A := Bool×(ℕ→Bool). f(γ) is g(γ) with the set of numbers of the nodes of B of height γ. So no coding of points by ordinals and no club is needed. F(γ,f): the set coded by f below level γ meets all R₀ n in infinite sets, where R₀ is taken at the first node of level succ γ in the system given by the first coordinates.
5. For an infinite B take a countable infinite subset, a bound b of its heights, and γ>b from Lemma W. The final step is that of `countablyCompactSpace`.
The main risk is step 3, the dependence on g|γ through `wellFounded_lt.fix`; step 2 needs the private parts of `TreeStage.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
