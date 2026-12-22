# Parcel `axioms`: Tr, and the relations among the principles

## 0. Conventions

**Labels for claims.**
- PROVED HERE: a paper proof is given below; no one has checked it independently.
- PROVED HERE*: the same, but the proof uses a standard fact that is named and not proved.
- PUBLISHED (read): I read the statement in the paper, and the proof where this is said.
- PUBLISHED (not read): known from a survey, a quotation or memory.
- LEAN: a declaration was read, not compiled; its path and name are given and it states what is claimed.
- GUESS.

No Lean was compiled and nothing was formalised. Lean paths are under `lean/TopologyByExample/`.

**Labels for models.**
- REALISED-LEAN: the model is built in Lean and the value is proved there.
- REALISED: the model is built in Lean, or is a named forcing over a model built in Lean; the value is proved on paper.
- LEAD: the model needs an axiom or a construction that is not yet in Lean; what would have to be formalised is said.

Large cardinals are allowed. Model 12 (PFA from a supercompact) is in Lean; PFA(S)[S] and MM are not.

**Names.**
- Tr: every autohomeomorphism of beta N \ N is trivial, that is, induced by a bijection between cofinite subsets of N.
- DS: diamond for stationary systems.
- OCA(aleph1): OCA for subsets of Baire space of size aleph1.
- NSV: an NSV tower exists. NSVs: a sigma-centred NSV tower exists.
- TC: the two-column principle (`Hypothesis` in `Theorems/Consolidated/GeneralLayer025.lean`).
- d_cl(omega1): the least size of a family of functions omega1 -> omega1 such that every function is bounded by a member of the family on a club.
- FS, CS: finite support, countable support.

**The library models.**
- 5a: L with aleph_{omega+1} subsets of omega1 added by countable conditions (`exists_ctm_ch_large_power`). It is the ground of 9a, 9c, 11a, 13a and A1, B1.
- 5b: L[Add(omega1, aleph3)] followed by Cohen reals. 7b is built over L[Add(omega1, aleph3)], and 9e is random reals over 7b.
- 9b and 9d are plain random extensions in Lean (`exists_ctm_random_over_cohen`, `exists_ctm_random_over_large_bounding`). The realised rows in `notes/forcing/universe-combinations.md` add a final Souslin-tree forcing to them. Every value below holds for both versions (2.6).

## 1. Values in the library models

| Model | Tr | diamond | DS | t=c, MA(s-c) | c=aleph2 | OCA | OCA(aleph1) | PFA | NSV | NSVs | TC |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| 1  | F | T | T | T | F | F | F | F | T | F | F |
| 2  | F | F | F | F | T | F | F | F | T | F | T |
| 3  | F | F | F | F | F | F | F* | F | T | F | ? |
| 4  | ? | F | F | T | T | ? | ? | F | ? | = NSV | F |
| 5a | F | T | F | T | F | F | F | F | T | F | F |
| 5b | F | F | F | F | T | F | F* | F | T | F | F |
| 6  | ? | F | F | T | T | F | F | F | T | T | F |
| 6b | ? | F | F | T | T | F | F | F | T | T | F |
| 7a | ? | F | F | T | T | F | F | F | T | F | F |
| 7b | ? | F | F | F | T | F | F | F | T | F | F |
| 8  | ? | F | F | T | T | ? | T | F | F | F | F |
| 9, 9a | ? | F | F | F | T | F | F* | F | T | F | F |
| 9b, 9c | ? | F | F | F | T | F | F* | F | T | F | F |
| 9d, 9e | ? | F | F | F | T | F | F | F | T | F | F |
| 10 | ? | F | F | F | F | ? | ? | F | ? | = NSV | ? |
| 11, 11a | F | F | F | F | T | F | ? | F | ? | F | F |
| 12 | T | F | F | T | T | T | T | T | F | F | F |
| 13, 13a | F | F | F | F | T | F | F* | F | T | F | ?, F |
| A, A1 | ? | F | F | F | T | F | F* | F | T | F | F |
| B  | F | F | F | F | T | F | F* | F | T | F | ? |
| B1 | F | F | F | F | T | F | F* | F | T | F | F |

F*: by the rule OCA(aleph1) => b > aleph1 (2.8), which is a GUESS for OCA(aleph1); for full OCA it is published.
"?": not settled. For 4, 8 and 10 the Lean theorem does not determine the model: it allows any bookkeeping, and
different choices give different values (section 9.2). Attempts for every "?" are in section 9.

Reasons for the values.
- **Tr.**
  - 1, 5a: CH, LEAN (`OpenProblems/Resolved/RemainderNontrivialUnderCH.lean`).
  - 2, 5b, 3: Cohen reals over CH (3.2), PUBLISHED (read).
  - 11, 11a, 13, 13a, B, B1: the Laver property over CH (3.2), PUBLISHED (read).
  - 12: OCA, LEAN.
- **diamond.**
  - 1: LEAN.
  - 5a: LEAN (`addOmega1Poset_forces_diamondIn`, `Forcing/Examples/SigmaCentredPart1.lean`; `exists_ctm_model5a_full`).
  - Elsewhere F, since CH fails.
- **DS.** 1 LEAN. DS gives diamond at every regular uncountable cardinal, hence GCH; 5a has 2^aleph1 > aleph2.
- **t = c.**
  - T in 4, 5a, 6, 6b, 7a, 8, 12 by CH or by MA(sigma-centred) with c = aleph2.
  - F in 7b (t < b there), and in 2, 3, 5b, the 9-family, 11, 13, A, B and their variants, where t = aleph1 < c. 10: 2.5.
- **OCA.**
  - F by b = aleph1 in 1-3, 5a, 5b, 9-9c, 13, 13a, A, A1, B, B1.
  - F in 6 and 6b: t > aleph1 with NSVs (2.3).
  - F in 7a, 7b, 9d, 9e: NSV without NSVs (2.3).
  - F in 11, 11a: OCA => Tr, and Tr fails.
- **OCA(aleph1).**
  - F under CH (2.8).
  - F in 6, 6b, 7a, 7b, 9d, 9e by 2.3.
  - T in 8 (LEAN, `exists_ctm_model8_oca_aleph1_ma_aleph1`) and 12 (LEAN, `ocaAleph1_of_pfa`).
- **PFA.**
  - F without MA(aleph1) or with c =/= aleph2.
  - F in 4, 6, 8: set forcing over L keeps square at large cardinals, which PFA refutes (Todorcevic; PUBLISHED, not read).
- **NSV.**
  - 1, 5a: CH (2.1).
  - 2, 3, 5b, 7a, 7b, the 9-family, A, A1: CH followed by Knaster forcing (2.1).
  - 13, 13a, B, B1: the parametrised diamond of non(M) (2.2).
  - 6, 6b: LEAN.
  - 8, 12: F by OCA(aleph1) with MA(aleph1) (LEAN, `oca_and_maAlephOne_implies_not_existsNSVTower` and the OCA(aleph1) form used in Model 8).
- **NSVs.**
  - T in 6 (MA(aleph1) makes the ccc poset sigma-centred) and 6b (LEAN).
  - F in 8, 12, which have no NSV tower. The other models: 2.4.
- **TC.**
  - T in 2: LEAN (`Axioms/Independence/CohenTwoColumns.lean`).
  - F by b = c in 1, 4, 5a, 6, 6b, 7a, 7b, 8, 11, 11a, 12.
  - F by cov(N) = c in the 9-family, A, A1.
  - F by 2^aleph1 > c > aleph1 in 5b, 13a, B1 (2.7).

## 2. Hypotheses with proofs

### 2.0 NSV posets
Let A be an increasing omega1-tower and C a club.
- A triple (x,a,k) is allowed for C if x < a and (x,a] misses C. Its set is (A_a \ A_x) \ k.
- A condition p is a pair of finite sets of allowed triples. U0(p) and U1(p) are the unions of their sets, and they must be disjoint.
- Conditions p and q are compatible iff U0(p) misses U1(q) and U1(p) misses U0(q), so a pairwise compatible finite set has a common lower bound. Hence **linked = centred**.
- P(A,C) is sigma-centred iff some countable family Z of subsets of N *separates* every condition p: some z in Z has U0(p) inside z and U1(p) disjoint from z.
- If C contains C', then P(A,C) is a suborder of P(A,C') with the same compatibility relation.

### 2.1 CH => NSV; Knaster forcing keeps NSV towers. PROVED HERE
*Construction.*
- By CH, list as E_v (v < omega1) all countable sets of pairs of finite sets of triples. Build A_d by recursion on d < omega1, keeping N \ A_d infinite. At a successor, add half of the complement.
- At a limit d, carry out an omega-sequence of steps, with omitted points t_0, t_1, ... chosen along the way. Treat every v < d whose E_v uses only ordinals below d, each infinitely often.
  - At a step for v, choose n larger than every omitted point so far and every number used so far.
  - For each of the finitely many traces (U0 cap n, U1 cap n) that occur in E_v, choose one q in E_v with that trace, and put (U0(q) u U1(q)) \ n into A_d.
  - Then put in A_a \ m for the next a of a fixed sequence cofinal in d, with m large.
  - What has been put into A_d so far is almost contained in one A_a, so a new omitted point can be chosen.

*ccc.* Let W be an uncountable antichain in P(A,C).
1. For each limit point d of C choose p_d in W, all distinct, with p_d not supported below d. No allowed triple straddles d: either a < d or x >= d.
2. Press down: on a stationary set S the part of p_d below d is a constant r. Let h_d be the part of p_d above d.
3. Take a countable E among the h_d (d in S) that contains, for every n and trace occurring among them, a member with that trace. Then E = E_v for some v.
4. Take d in S beyond v and beyond the ordinals used in E. A_d is almost contained in A_x for every x >= d, so the sets of h_d meet A_d only below some n0.
5. Take a step n > n0 for v at stage d, and the q in E chosen there with the trace of h_d on n.
6. Beyond n the sets of q lie in A_d and those of h_d miss A_d; below n the two have the same trace. So q and h_d are compatible, and r is compatible with both.

So two members of W are compatible, a contradiction.

*Preservation.* Let Q be Knaster. P(A,C) stays ccc after Q for every ground club C: a Knaster poset times a ccc poset is ccc. A club of the extension contains a ground club, since Q is ccc. Then use the last remark of 2.0.

### 2.2 diamond(non(M)) => NSV. PROVED HERE
This is the parametrised diamond of Moore, Hrusak and Dzamonja. It holds in CS iterations of length omega2 of Borel forcings Q, each equivalent to P(2)+ x Q, when non(M) = aleph1 (their Thm 6.6, PUBLISHED (read)). This covers 13, 13a, B and B1.
- Run 2.1 with the limit step driven by a real y: all choices at d are read from y.
- Given a code f for the tower below d and a sequence e -> p_e (e < d), choose a club of d for which p_e is supported below d whenever e < d. On it, for each fixed lower part r, the (n, trace) that occur for unboundedly many e occur already below d.
- Let F(f|d) be the countable union over tasks (r, n0) of the closed nowhere dense sets of y that serve the task E_r = {upper part of p_e : e < d, lower part r} at no step beyond n0.
- Let g(d) be the guess, which avoids F(f|d) for stationarily many d, and define A_d from g(d).
- Given an antichain, code it together with the tower into f. On the stationary set of correct guesses press down as in 2.1. At a late d the trace of the upper part of p_d occurs in E_r, and the last paragraph of 2.1 applies.

### 2.3 OCA(aleph1) and NSV
- **OCA(aleph1) => (P(A,C) ccc iff sigma-centred). PROVED HERE.**
  - Colour pairs of the at most aleph1 points (U0(p), U1(p)) of P(N)^2: the open colour is incompatibility.
  - An uncountable homogeneous set of the open colour is an uncountable antichain.
  - A countable cover by homogeneous sets of the other colour is a cover by linked, hence centred, pieces.
  - Hence **NSV, ~NSVs => ~OCA(aleph1)**.
- **MA(aleph1) => (NSV iff NSVs).** Standard: under MA(aleph1) every ccc poset of size aleph1 is sigma-centred.
- **t > aleph1, NSVs => ~OCA(aleph1). LEAN, together with a reading of the proofs.**
  - `completelyNormalSpace_gammaN_of_maSigmaCentred` (`Spaces/CompactHausdorffBatch13SuslinNSV.lean`) assumes MA(sigma-centred) and not CH. It uses the axiom only through its case aleph1 (`hMA1`, line 408). By Bell's theorem (PUBLISHED, not read), that case is t > aleph1.
  - `oca_not_completelyNormal_gammaN` applies OCA once, to `range (tripleCode A)`, a set of size at most aleph1. Its Lean statement assumes full OCA; restating it for OCA(aleph1) needs the transfer from that code space to Baire space.
  - Hence **t > aleph1, OCA(aleph1) => ~NSV**.

### 2.4 Failure of NSVs
For a countable family Z of subsets of N and x < omega1, let a*(Z,x) be the least b > x such that Z fails to separate the condition with sets A_b \ A_x and A_{b+1} \ A_b.

**a*(Z,x) < omega1.** Otherwise one z in Z works for two indices b < b'. Then z contains A_{b'} \ A_x, which almost contains the infinite set (A_{b+1} \ A_b) \ A_x. But z misses A_{b+1} \ A_b, a contradiction.

**NSVs => d_cl(omega1) <= c. PROVED HERE.**
- Given h, take a club C whose consecutive members c < c' satisfy c' > h(c) + 1.
- If Z separates P(A,C), then a*(Z,c) + 1 >= c' > h(c) + 1 for c in C.
- So the functions a*(Z,.) + 1, one for each countable Z, form a club-dominating family of size c.

d_cl(omega1) >= aleph2 by diagonalisation, so **CH => ~NSVs**.

**Homogeneous extensions of CH (2, 3, 5b, 9, 9a-9c). PROVED HERE.**
- The forcing is Cohen, random, or Cohen followed by random, on an index set. A name for the tower uses aleph1 coordinates S.
- By CH there are aleph1 names for countable families Z, up to permutations of the coordinates that fix S.
- For each type v, the ccc gives a ground function a_v that bounds a*(Z_v,.).
- A ground club whose consecutive members satisfy c' > sup_{v<c} a_v(c) + 1 defeats every Z.

**FS iterations of length omega2 of sigma-linked posets over CH (7a, 7b, A, A1). PROVED HERE*.**
- The tower lies in an intermediate model, which satisfies CH. Choose C there with P(A,C) not sigma-centred.
- Z lies in an extension by a sigma-linked tail (standard for lengths below c+).
- Suppose R = union R_m with each R_m linked, and R forces P(A,C) = union Q_n with each Q_n centred. Then each set {p : some r in R_m forces p in Q_n} is linked, so P(A,C) was already sigma-centred. Contradiction.

**Random reals over 7a (9d). PROVED HERE.**
- Let V be a stage of 7a (it satisfies CH). Let the tower be in V[x], with x random on aleph1 coordinates. Let Q = union Q_m be the sigma-centred tail that adds a name for Z, and K the countably many further random coordinates.
- In V[x], P(A,C) is not sigma-centred. Let b(r,n) be the Q-name for the Borel set of random values that force r into the n-th centred piece.
- Extend each Q_m to an ultrafilter and take limits along it. For a clopen N in 2^K, D -> lim mu(b(r,n) cap (D x N)) is finitely additive on Borel sets of V and at most mu(D)mu(N). So it has a density f(r,n,m,N) in V.
- The pieces {r : f(r,n,m,N)(x) > mu(N)/2} are linked: if r, r' lie in one piece and are incompatible, then on a set D of positive measure some condition makes b(r,n) and b(r',n) meet in D x N, which forces them compatible.
- By Lebesgue density the pieces cover. So P(A,C) was sigma-centred in V[x], a contradiction.

**Models with 2^aleph1 > c (5b, 7b, 9a, 9c, 9e, 11a, 13a, A1, B1). PROVED HERE.**
These models have the form V1[G]:
- V1 = V0[g], with V0 a model of CH and g = (g_i : i in I) generic for Add(omega1, I) with countable conditions. |I| = aleph3 for 5b, 7b, 9e and aleph_{omega+1} for the others.
- G is generic for P in V1, where P preserves omega1 and has a dense set of size at most aleph2.

Suppose that a family of size c = aleph2 club-dominates in V1[G].
1. Some member d bounds g_i on a club C_i for more than aleph2 many i.
2. Add(omega1, I) has the aleph2-chain condition, so the dense set of P and a nice name for d lie in V0[g|J] for some J with |J| <= aleph2. Fix such an i outside J.
3. In V1[G] let N be a countable elementary submodel containing g, G, i, d, C_i and the names, and put delta = N cap omega1.
4. A condition of the ground forcing that lies in N has its coordinate-i domain inside delta.
5. Let g' be g with the values g_i(delta) and d(delta)+1 swapped at the point (i, delta). This swap is an automorphism in V0, so g' is generic and V0[g'] = V0[g]. G is still generic over that model, and d keeps its value, since its name does not involve coordinate i.
6. The conditions of N cap (g*G) are unchanged, so they lie in the new generic filter. Two of them matter.
   - The one forcing "g_i <= d on the named club" shows that g'_i <= d on the new interpretation C' of the club name.
   - Those forcing points of the club into (b, delta), for b < delta, show that delta is in C'.
7. So g'_i(delta) <= d(delta), against g'_i(delta) = d(delta)+1.

Hence d_cl(omega1) > c, and NSVs fails.

**CS iterations 11, 13, B. PROVED HERE*.**
- The tower lies in an intermediate model V of CH. For a condition p and a name Z, the supremum of the b such that p forces Z to separate every condition with ordinals in [x,b] is countable.
- Standard fact used: a condition and a name for a real can be read in the subiteration on a countable set of coordinates, and the forcing relation for arithmetical statements depends only on the isomorphism type. For iterated Laver, Miller and Sacks forcing this follows from the representation of conditions by Borel codes (Zapletal; PUBLISHED, not read).
- Then there are aleph1 types under CH, and a club C chosen against all of them defeats every Z.

### 2.5 t < c in Model 10. PROVED HERE*
The iterands have size at most aleph1, so the first aleph2 Cohen reals stay nonmeagre (a direct proof is in `compact-convergence.md` 2.4). So t <= b <= non(M) <= aleph2 < c.

### 2.6 A final Souslin-tree forcing
Let T be a Souslin tree of a CH ground V. T adds no countable sequences, so V[T] satisfies CH and the Cohen, random and FS sigma-centred posets of V are posets of the same kind in V[T]. The final model is that extension of V[T], and the proofs of 2.1, 2.4 and 2.7 apply to it. A tower of V built by 2.1 is an NSV tower in V[T] as well, since the countable sets E_v are the same.

### 2.7 The two-column principle
**TC <=> c regular, 2^{<c} = c and TwoColumns(c). PROVED HERE.**
- `Hypothesis` gives I, C_i and an injection of the sum of the power sets of the C_i into P(N). Put D_i = intersection of the C_j with j >= i. The D_i increase, cover P(N) and still inject. So |I| <= c and 2^{|D_i|} <= c.
- If I has a last element, 2^c <= c, which is impossible. So P(N) is an increasing union of cf(I) sets D_i, each with 2^{|D_i|} <= c, so each of size < c.
- If c were singular, the sizes |D_i| would be cofinal in c. Then 2^{<c} = c and c^{cf c} = 2^{cf c} <= c, against Konig's theorem.
- So c is regular, cf(I) = c and 2^{<c} = c. Transfer the columns along an increasing cofinal map f : c -> I, using g(i) = the least v with f(v) >= i.
- Conversely take I = c and D_i the initial segments of an enumeration of P(N).

Hence **2^aleph1 > c > aleph1 => ~TC**.

**b = c => ~TC. PROVED HERE.**
1. On N x N let L = {E : almost all columns of E are cofinite}, a proper filter. List the sets not in L as E_v (v < c).
2. By recursion choose functions l_i < h_i < k_i:
   - l_i is eventually above k_j for all j < i;
   - for each v < i, h_i is eventually above the first point >= l_i(n) of the column n of N x N \ E_v, on the infinitely many columns where that complement is infinite;
   - k_i is likewise above h_i.

   b = c lets each choice bound fewer than c functions.
3. Put A_i = {(n,m) : l_i(n) <= m < h_i(n)} and B_i = {h_i(n) <= m < k_i(n)}. No A_i or B_i with i > v lies in E_v, so the hypothesis of TwoColumns holds for L.
4. A_i and B_i are disjoint, and all the sets are pairwise almost disjoint. Given u, disjointness of A_i and B_i makes u injective.
5. For distinct S1, ..., Sk, every pattern with S1, S2 on the A side needs its own point of the finite set A_{u(S1)} cap A_{u(S2)}. There are 2^{k-2} patterns, a contradiction for large k.

**cov(N) = c => ~TC. PROVED HERE.**
- Split N into finite sets J_n with sum 1/|J_n| finite, and let L = {E : sum |J_n \ E|/|J_n| < infinity}.
- For E not in L, a random element of the product of the J_n leaves E infinitely often (Borel-Cantelli), and it is eventually different from any given function.
- Fewer than c null sets do not cover, so we can choose functions f_i, g_i whose graphs leave all earlier E_v, are eventually different from all earlier functions, and are disjoint from each other. Finish as before.

**Not a refutation: cov(M) = c.** Graphs of functions are no use here: a real that is generic over fewer than c meagre sets is infinitely often equal to each given function, so it cannot be made eventually different from them. This is consistent with Model 2, where cov(M) = c and TC holds.

**TC => every separable compact Hausdorff space of size > c contains beta N.** LEAN (`containsBetaNat`). It is a topological consequence only; I found no converse.

### 2.8 Other implications
- diamond => CH: LEAN (`Axioms/SetTheoryFoundation.lean`, `ch_of_diamond`). diamond => Souslin tree: LEAN (`diamondIn_implies_existsBinarySouslinTreeIn`, `Forcing/Layer012.lean`).
- PFA => OCA and not NSV: LEAN (`oca_of_pfa`, `not_existsNSVTower_of_pfa`, `Axioms/PFAConsequences.lean`). PFA => MA(aleph1): LEAN (`martinsAxiomKappa_alephOne_of_pfa`). PFA => c = aleph2: PUBLISHED (not read).
- **OCA => b = aleph2**: Todorcevic, quoted in Moore's 2021 paper on OCA, PUBLISHED (read there; original not read). Moore treats OCA => c = aleph2 as open, and proves it from OCA together with OCA[ARS].
- **OCA(aleph1) => b > aleph1: GUESS.** I expect Todorcevic's proof to use only an unbounded chain of length b. My own attempt at a proof (section 9.6) does not close.
- **CH => ~OCA(aleph1). PROVED HERE.** Under CH, Baire space has size aleph1, so OCA(aleph1) is OCA for all subsets of Baire space, which is OCA (LEAN, `ocaBaire_iff_oca`). That gives b = aleph2, against CH.
- MA(sigma-centred) <=> t = c: Bell; Malliaris-Shelah. PUBLISHED (not read).
- **OCA does not give t > aleph1.** Farah, "OCA and towers in P(N)/fin", Thm 1, PUBLISHED (read with proofs).
  - Lemma 1: forcing with a ccc complete Boolean algebra that adds no reals (for instance a Souslin tree) preserves OCA.
  - Lemma 2: forcing with a Souslin tree makes t = aleph1.
  - Lemma 4 and its Claim: the standard OCA iteration preserves Souslin trees.
- Moore, Thm 2 (read): if OCA holds and Q is a ccc forcing that adds a real but no dominating real, then OCA fails after Q.

## 3. Part 1: Tr

### 3.1 OCA => Tr
LEAN: `trivial_of_ocat` in `OpenProblems/Resolved/Helpers/OcaTrivial.lean` (De Bondt, Farah, Vignati). No MA is used.
- OCA is applied, through `ocaSharp_of_ocat`, to coloured sets indexed by all reals or branches, which have size c (`selector_dichotomy`; `tree_branch_mem_Jsigma` with `nonempty_coverData`).
- The rest of the proof is ZFC.
- So the proof does not go through with OCA(aleph1), and 3.3 shows that no proof can.

### 3.2 Hypotheses refuting Tr
- CH: LEAN.
- A bowtie (D_a, f_a), a < omega1: Brian-Dow arXiv:2601.19999, Thm 2.1, PUBLISHED (read).
- diamond(LP), from the same paper (Thm 3.3, proof read). It holds in CS iterations of length omega2 over CH of Borel tree forcings that have the Laver property and are each equivalent to their product with P(2)+. Cor. 3.6 names the Laver, Miller and Sacks models.
- d_{f!,g}(F) = aleph1 for some f, g with f/(g k^g) -> infinity and some filter F generated by an omega1-tower: Shelah-Steprans 2015, Lemma 4.1, Cors 4.2 and 4.3, PUBLISHED (read).
  - F = the cofinite filter is allowed (Cor 4.2).
  - Their section 5 observes that the Laver property over a ground of CH gives d_{f!,g} = aleph1. So **a CS iteration over CH of proper posets with the Laver property refutes Tr**. Posets that add no reals (R, Souslin trees) count, since the Laver property is preserved by CS iterations.
- An aleph1-generated P-point (Baumgartner): PUBLISHED (not read; quoted in the survey arXiv:2201.11618).
- k Cohen reals over CH: Brian-Dow arXiv:2603.07214, Main Theorem, PUBLISHED (read, with the proof of part (3)).
  - For k < aleph_omega no further hypothesis is needed.
  - For k >= aleph_omega it needs a sage Davies tree of length k (k regular) or k^omega (k singular). Such trees exist under SCH with square at cardinals of countable cofinality, so they exist over L. This gives Model 3, with k = aleph_omega and tree length aleph_{omega+1}.

**d = aleph1 does not refute Tr.** Farah-Shelah, "Trivial automorphisms" (2014), PUBLISHED (not read; as reported in the survey). From a measurable cardinal they get Tr with d = aleph1 and 2^aleph0 < 2^aleph1.

### 3.3 OCA(aleph1) + MA(aleph1) + c = aleph2 do not prove Tr (from PFA)
Let V be a model of PFA (Model 12). Let P be the poset of one-to-one partial functions f on N that map each interval [2^n, 2^{n+1}) into itself, with the number of points of the intervals missing from dom f unbounded. P is ordered by almost-extension.

Facts from Shelah-Steprans, arXiv:math/9308214, PUBLISHED (read):
- P is countably closed (Lemma 2.2).
- A generic filter for P gives a nontrivial autohomeomorphism (Thm 2.1).
- Lemma 2.1: under MA(lambda), an increasing sequence of length at most lambda that has an upper bound f' (in P or not) has an upper bound in P.
- Lemma 2.4: if a chain F is built with generic conditions over suitable countable submodels, the poset P(F) is ccc.

**P adds no omega1-sequences of ground elements over V. PROVED HERE*, from these lemmas.**
1. Let D_v (v < omega1) be dense open subsets of P. Let Col collapse c to aleph1 with countable conditions. In V^{Col}, diamond holds, P is unchanged and P is still countably closed.
2. In V^{Col} build an increasing chain F = (f_v : v < omega1) with f_{v+1} in D_v. At limit stages use Lemma 2.4 for countable submodels that contain the diamond guesses for antichains. Then P(F) is ccc.
3. P(F) is the poset of g in P with g almost equal to some f_v, ordered by inclusion. Its generic union f' is a total bijection of N, since a missing point of an interval can always be added inside the interval. f' almost contains every f_v. (f' itself is not in P.)
4. Col * P(F) is proper. PFA applied to aleph1 dense sets gives in V a chain F with f_{v+1} in D_v and a real f' that almost contains every f_v.
5. MA(aleph1) holds in V, so Lemma 2.1 gives f in P above the chain. As f lies below each f_{v+1} and each D_v is open, f is in every D_v. Starting the chain below any given condition shows that the intersection of the D_v is dense.

**Consequences.**
- P adds no new subsets of omega1 and no reals. omega2 is preserved, since a collapse would be a new omega1-sequence of ground ordinals. So H(omega2) is unchanged.
- OCA(aleph1), MA(aleph1), c = 2^aleph1 = aleph2 and not NSV are statements about H(omega2), so they persist, while Tr fails.
- By 3.1 full OCA fails in V^P.
- Model status: LEAD.

**What formalising V^P would take.**
(a) The poset P, and Lemmas 2.1, 2.2, 2.4 of Shelah-Steprans.
(b) The nontriviality of the generic autohomeomorphism (their Thm 2.1, a direct density argument).
(c) The distributivity argument above: diamond after Col, built from the existing Add(omega1) diamond; an application of the Lean PFA to Col * P(F), which needs properness of a two-step iteration of a countably closed poset and a ccc poset.
(d) A transfer lemma: an extension with the same H(omega2) satisfies the same internal OCA(aleph1), MA(aleph1), c = 2^aleph1 = aleph2 and not-NSV sentences.
(e) The internal statement of Tr and its failure.

Items (a), (b) and (e) are elementary. (c) needs the most new work, and (d) is mostly bookkeeping on the internal sentences.

### 3.4 Not settled
- The 9-family, A and A1: section 9.5.
- 4, 6, 6b, 7a, 7b, 8, 10: section 9.2.

## 4. OCA + MA(aleph1) + c = aleph2 from ZFC
Farah (proof of Lemma 4) and Moore (proof of Thm 3) both describe this as the standard iteration with diamond as a reflection device; both papers read, the original construction not read. The proof below fixes the bound on the witnesses in the ground model, so a single stage suffices and no Fodor argument in the extension is needed. PROVED HERE*, where * marks the CH lemma of 4.4, which is in Lean.

### 4.1 Setting
- M is a countable transitive model of V = L. P is the finite-support iteration `fsIterPoset M book` of length omega2; here omega1 and omega2 are those of M.
- D_b = `fsDomain M b` is the set of finite partial functions from b to omega1. It does not depend on `book`.
- FS = `finSeqs omega`. An open symmetric colouring K0 is given by a symmetric set B of pairs from FS: {x,y} is in K0 iff (x|k, y|l) is in B for some k, l.
- S' = {a < omega2 : every countable subset of a that lies in M is bounded below a} (`CountablyBounded M a`). Its members are limits of cofinality omega1.

### 4.2 Lemmas
**Lemma 1 (tree codes). PROVED HERE.**
- Replace B by B° = {(s,t) : s and t incompatible, and some (s',t') in B has s' an initial part of s and t' of t}. B° is symmetric, upward closed and in the model, and defines the same K0 on pairs of different points: if x =/= y and (x|k, y|l) is in B, then long enough extensions of x|k and y|l are incompatible.
- For T, a subset of omega x FS, put:
  - Cov(T,x): for some n, (n, x|k) is in T for all k;
  - K1c(T): no (n,s), (n,t) in T have (s,t) in B°.
- Claim: in any transitive model N containing X and B, the set X is sigma-K1-homogeneous iff some T in N has K1c(T) and Cov(T,x) for all x in X. Both formulas are Delta_0.
- Proof, forward: given homogeneous sets H_n, let T = {(n, h|k) : h in H_n}. Two members of T coming from one h are compatible, so they are not in B°; two coming from h =/= h' in the same H_n do not form a K0 pair.
- Proof, backward: given T, let H_n = {x : (n, x|k) in T for all k}.

**Lemma 2. PROVED HERE.** S' is stationary in M. Apply `exists_closure` with the test "some c in C lies strictly between b and a"; the a obtained is a limit of points of C.

**Lemma 3 (coding). PROVED HERE.**
- In M fix a bijection e from omega2 onto Z x D_{omega2}, where Z = (omega2 x omega x omega) + (FS x FS) + {*}.
- A triple (tau, tauB, p1) is coded by A = e^{-1}[{(z,t) : t in tau(z) or t in tauB(z), or z = * and t = p1}]. Here tau and tauB assign countable subsets of D_{omega2} to points of omega2 x omega x omega and of FS x FS, and p1 is in D_{omega2}.
- On a club of a, e maps a onto the part of Z x D_a below a.
- Fix surjections s_a : omega1 -> a in M. From A cap a, for such a with tauB, p1 and tau|a inside D_a, the triple (p1, tau^a, tauB) is recovered, where tau^a(i,n,m) = tau(s_a(i),n,m).

### 4.3 The iteration and the theorem
**The iteration.**
- Let (g_a : a in S') be a diamond sequence on S': for each subset A of omega2 in M, the set {a in S' : A cap a = g_a} is stationary. L satisfies diamond on every stationary subset of omega2.
- At a in S': decode g_a. If it gives an instance, use the first good pair for that instance and P_a when there is one; otherwise force with the trivial poset.
- At successor stages: do the MA(aleph1) bookkeeping of Model 8.

**Theorem.** If G is P-generic over M, then M[G] satisfies OCA, MA(aleph1) and c = 2^aleph1 = aleph2. PROVED HERE*.

*Proof.* MA(aleph1) and the cardinal arithmetic are as in Model 8. Let X, B be in M[G], with X a set of reals that is not sigma-K1-homogeneous. As c = aleph2, X = {x_i : i < omega2} for some sequence x in M[G]. Take nice names tau for x and tauB for B.

*Bound.*
- For b < omega2 let NT_b be the set of functions in M from omega x FS to countable subsets of D_b. GCH in M gives |NT_b| <= aleph1. Write T_r for the value of r.
- By Lemma 1, in M[G]: for every b and every r in NT_b with K1c(T_r) there is an i with not Cov(T_r, x_i). Some p1 in G forces this.
- In M let R(b,c) say: p1 forces that for every r in NT_b with K1c(T_r) there is i < c with not Cov(T_r, x_i).
- For each b some c < omega2 has R(b,c). In any generic extension through p1, the least witnesses for the at most aleph1 many r are bounded below omega2, so the conditions that decide a bound are dense below p1. A maximal antichain of them is countable; take c the supremum of their bounds.
- Let h(b) be the least such c. Then h is in M.

*Choice of a.*
- Let C be the club of a that lie in the club of Lemma 3, are closed under h, lie above the supports of p1 and tauB, and have tau(i,n,m) inside D_a for i < a.
- Let A code (tau, tauB, p1), and take a in S' cap C with g_a = A cap a.

*At stage a the set X^a = {x_i : i < a} is not sigma-K1-homogeneous.*
1. Let K be P_a-generic with p1 in K, and extend it to a P-generic G' with G' cap D_a = K (`fsIter_generic_extend`). The names tau^a and tauB have the same values for K and G'.
2. Suppose that some T in M[K] witnesses Lemma 1 for X^a. T has a nice name r whose sets of conditions are countable and come from D_a.
3. Only countably many ordinals occur in r and a is in S', so r is in NT_b for some b < a.
4. In M[G'], K1c(T) holds (it is Delta_0), so R(b, h(b)) gives i < h(b) <= a with not Cov(T, x_i). But x_i is in X^a, and Cov(T, x_i) holds in M[K]. This contradicts absoluteness.

*Conclusion.*
- The hypothesis of `oca_stage_witness_exists` holds at a, so a good pair was chosen there. CH holds at stage a.
- The generic object at a gives an uncountable K0-homogeneous subset of X^a, hence of X (second half of `oca_fsIter_satisfies_OCAAleph1In`). QED

### 4.4 The poset under CH (in Lean as `oca_exists_ccc_hom_subset_of_ch`)
**Lemma.** Assume CH, and let X be not sigma-K1-homogeneous. Then some uncountable Y inside X has a ccc poset of finite K0-homogeneous subsets.

**Construction of Y.**
- List as W_v (v < omega1) the countable subsets of the finite powers X^k.
- For W inside X^{k+1} and z in X^k, let E(W,z) be the intersection, over neighbourhoods O of z, of the closures of {w_k : w in W, w|k in O}.
- Let Bad(W,z) be the set of x in E(W,z) with no y in E(W,z) such that {x,y} is in K0. Bad(W,z) is K1-homogeneous.
- Choose y_v in X, different from the earlier ones and outside every Bad(W_u, z) with u < v and z a tuple of earlier points. This is possible because countably many K1-homogeneous sets do not cover X.

**ccc.**
1. Let F be an uncountable family of conditions. By a Delta-system argument and thinning, they have the form r u {a_0, ..., a_{m-1}}, with the a_i increasing in index and lying in fixed basic boxes U_i, where U_i x U_j lies in K0 for i =/= j, and also against r.
2. Let W be a countable dense subset of the set of these m-tuples. Take a tuple a with indices beyond those of W and of the projections used below, and put z = a|(m-1).
3. As W is dense, a_{m-1} is in E(W,z) and not in Bad(W,z). So some y' in E(W,z) has {a_{m-1}, y'} in K0. Take disjoint basic N around y' and N' around a_{m-1} with N x N' inside K0.
4. Since y' is in E(W,z), z is in the closure of W' = {w|(m-1) : w in W, w_{m-1} in N}. Repeat with W' and z.
5. After m steps some w in W has {w_i, a_i} in K0 for every i. With the boxes, r u w u a is homogeneous, so two members of F are compatible.

### 4.5 Lean status (model: LEAD)
| # | Item | Status |
|---|---|---|
| E1 | V = L, GCH, DS | EXISTS (`exists_ctm_constructible`, `diamondStatIn_of_satisfies_axL`) |
| E2 | ccc, restriction and extension of stage generics | EXISTS (`fsIter_hasCCC`, `fsIter_generic_restrict`, `fsIter_generic_extend`) |
| E3 | CH at stages | EXISTS, private (`oca_fsIter_stage_chIn`) |
| E4 | 4.4 | EXISTS, private (`oca_exists_ccc_hom_subset_of_ch`) |
| E5 | a good pair exists when every P_a-generic through p1 makes the set not sigma-K1 | EXISTS, private (`oca_stage_witness_exists`) |
| E6 | from a good stage to an uncountable homogeneous set | EXISTS inside `oca_fsIter_satisfies_OCAAleph1In` |
| E7 | MA(aleph1), cardinal arithmetic | EXISTS (`fsIter_satisfies_MA_aleph1`, `ccc_aleph2_poset_cardinal_bounds`) |
| E8 | closure points, regularity of omega2 | EXISTS (`exists_closure`, `CountablyBounded`, `aleph2_regular`) |
| E9 | the OCA sentence and its reading | EXISTS (`OCAIn`, `satisfies_ocaSentence_univ_iff`, `ocaBaire_iff_oca`) |
| L1 | Lemma 1 with B° | MISSING, elementary |
| L2 | Lemma 2; S' as a stationary system | MISSING, short |
| L3 | Lemma 3 and the decoder | MISSING, the longest technical item |
| L4 | `oca_build_bookkeeping` for given tags and books | REFACTOR |
| L5 | names for x : omega2 -> reals, and p1 | MISSING |
| L6 | the bound on NT_b, R, h and the club C | MISSING |
| L7 | X^a is not sigma-K1 for every P_a-generic through p1 | MISSING (replaces `oca_final_step4_allGen`) |
| L8 | split `oca_fsIter_satisfies_OCAAleph1In` after Step 4 | REFACTOR |
| L9, L10 | assembly; a certificate for `SetTheory.OCA` | MISSING, following `model8ConsistentWithZFC` |

OCA => Tr then gives Tr in the same model.

### 4.6 Variant with a Souslin tree. PROVED HERE*
Let T be a Souslin tree in L. Use only sigma-centred posets for the MA bookkeeping. Then:
- T stays Souslin. For the posets of 4.4: T adds no countable sequences, so X^a is still not sigma-K1 (covers are coded by reals), the list W_v is unchanged, and the proof of 4.4 works in V[G_a][T]. Sigma-centred posets keep T, and so do FS limits (Farah, Claim (c), read).
- The model has OCA, t = c = 2^aleph1 = aleph2 and the tree T.
- Forcing with T then preserves OCA (Farah, Lemma 1), makes t = aleph1 (Farah, Lemma 2; MHD 6.15 for a general Souslin tree) and adds no reals. So s, b, d, cov(M) and non(M) stay above aleph1: by the ccc, a family of aleph1 reals of the extension lies in such a family of the ground.
- There is no uncountable Q-set.
  - Name X = {x_v} and let level e(v) of the tree decide x_v. Put x_v into Y iff the generic branch takes the first successor at a fixed node above level e(v).
  - If Y were the trace on X of an F_sigma set, a ground real would code that set, and some node s would force this. Above s take a node of level e(v). It decides whether x_v lies in the F_sigma set, but not whether x_v is in Y.
- Starting from a pair of Souslin trees with ccc product, forcing with one tree keeps the other. This gives **cell 1, plain T, with OCA**.
- Starting instead from a coherent Souslin tree, and including in the iteration all posets Q of size aleph1 with Q x S ccc (the posets of 4.4 qualify by the argument above), gives **cell 1, plain S, with OCA**. This uses the coherent-tree method of `Forcing/CoherentTree/Models.lean`.

Model status: LEAD. It needs everything in 4.5, plus the tree-preservation property of the chosen good pairs and the existing Souslin-pair and coherent-tree extension theorems.

## 5. Rules
The thirteen exact letters used here: BN = CH, X = 2^aleph1 > c, Hu = b > aleph1, C = t > aleph1, Co = MA(aleph1).

    diamond => BN, Souslin tree          DS => diamond, GCH
    BN => t=c, ~c=aleph2, NSV, ~NSVs, ~TC, ~OCA(aleph1), ~PFA, ~Tr
    t=c, ~BN => C, ~X                    t=c <=> MA(sigma-centred)
    c=aleph2, C => t=c
    PFA => OCA, Co, c=aleph2, t=c, ~NSV, ~TC, Tr
    OCA => OCA(aleph1), Hu, Tr, ~BN      OCA(aleph1) => Hu  (GUESS)
    OCA, c=aleph2 => ~TC
    OCA(aleph1), NSV => NSVs             Co, NSV => NSVs          NSVs => NSV
    C, OCA(aleph1) => ~NSV               C, NSVs => ~OCA(aleph1)
    X, ~BN => ~TC                        b=c => ~TC               cov(N)=c => ~TC
    d_cl(omega1) > c => ~NSVs            TC => c regular, 2^{<c}=c
    Laver property over CH (CS) => ~Tr   aleph1-generated P-point => ~Tr

**Redundant sentences.**
- MA(sigma-centred) is t = c, and with c = aleph2 it is the letter C.
- With MA(aleph1) or OCA(aleph1), NSVs is NSV.
- Under CH only diamond and DS carry information.

No other equivalence was found.

**Working-list candidates**: OCA(aleph1); OCA[ARS]; b = c; cov(N) = c; diamond(non(M)); diamond(LP); d_cl(omega1) <= c;
omega1-bowtie; aleph1-generated P-point; sage Davies trees; the Laver property over a CH inner model.

## 6. The 101 rows: what the rules decide
Row groups:
- G0: the CH rows, T and S (2 rows).
- G1: t > aleph1 with a Souslin tree.
- G2: t > aleph1 with SH and not MA(aleph1).
- G3: MA(aleph1).
- Cb1: the 60 cell rows with b = aleph1 (cells 3, 4, 7-12P).
- Cb2: the 36 cell rows with b > aleph1 (cells 1, 2, 2B, 5, 6, 6B).
- Pw: the 32 power rows.

| Principle | Decided by the rules |
|---|---|
| diamond, DS | F outside G0 |
| t=c, MA(s-c) | T in G0; F in all 96 cell rows |
| PFA | F outside G3 |
| OCA | F in G0 and Cb1 |
| OCA(aleph1) | F in G0; F in Cb1 if the GUESS rule holds |
| NSV | T in G0 |
| NSVs | F in G0; NSVs = NSV in G3 |
| TC | F in G0 and Pw; F in G1, G2, G3 and Cb2 when c = aleph2 |
| Tr | F in G0 |

Rows not decided by the rules, with the models that realise each value, are in 9.1.

## 9. Further results and attempts

### 9.1 The six principles over the 101 rows
Witness models are named as in `universe-combinations.md`. Every value of a principle in a witness model is proved here
on paper unless it is marked LEAN.

**OCA.**
- G0, Cb1 (62 rows): F by ZFC.
- G3: both values. T: 12, REALISED-LEAN. F: 6, REALISED, by 2.3.
- G1: both values. F: 7a, REALISED. T: 4.6 without the final tree forcing, LEAD.
- G2: unknown. The mixed iteration (`Forcing/MixedIteration/Model.lean`) is the natural witness. Neither value is known there; see 9.6.
- Cb2, F realised (REALISED):
  - cell 1 power T (7b);
  - cell 6 power T and plain T (9e, 9d);
  - cell 6 power S and plain S: random reals over Model 12, by Moore Thm 2. Use `randomPoset_martinProfile`; over Model 12 it gives the profile of r/MA, SH included;
  - cell 6B power T, plain T, power S, plain S (11a, 11, Laver/R): Tr fails by 3.2;
  - cell 2B power T, plain T, power S, plain S (Mathias, Mathias/R): Tr fails by 3.2 (Mathias has the Laver property);
  - cell 5 power T and plain T (Hechler FS: NSV and not NSVs);
  - cell 5 Q T and cell 1 Q T (FS sigma-centred posets over GCH: NSV and not NSVs).
- Cb2, T: cell 1 plain T and plain S (4.6), LEAD.
- Cb2, unknown: cell 1 power S, Q S; cell 2 (six rows, which have no model); cell 2B Q T, Q S; cell 5 power S, plain S, Q S; cell 6 Q T, Q S (no model); cell 6B Q T, Q S. The Cb2 power rows with OCA true are also unknown: see 9.6.

**OCA(aleph1).**
- G0 F.
- G3 both: T in 8, 12; F in 6.
- G1 both: F in 7a. T: Model 8 run over a Souslin tree with sigma-centred MA bookkeeping, as in 4.6; LEAD, since it is a refactor of Model 8.
- Cb1: F if the GUESS rule holds. No model with OCA(aleph1) and b = aleph1 is known to me.
- Cb2: F where NSV holds and NSVs fails (cell 1 power T and Q T; cell 5 power T, plain T, Q T; cell 6 power T and plain T, all REALISED). T in cell 1 plain T and plain S (LEAD). The rest is unknown.

**NSV.**
- G0 T.
- G1 both: T in 7a, 6b; F in 4.6 without the final forcing (LEAD), by 2.3.
- G2 unknown.
- G3 both: T in 6; F in 8, 12.
- Cell rows, T realised (REALISED):
  - cell 1 power T (7b) and Q T; cell 3 power T (Fischer-Steprans); cell 5 power T, plain T and Q T; cell 6 power T and plain T (9e, 9d);
  - cell 7 power T and plain T (A1, A); cell 8 power T, plain T and Q T (5b; 2, 3); cell 9 power T and plain T (9c, 9b);
  - cell 10 power T and plain T (13a, 13); cell 11P power T and plain T (9a, 9); cell 12P power T and plain T (B1, B);
  - also cell 6 power S and plain S: random over Model 6, where the tower of Model 6 stays NSV because random forcing is Knaster.
- Cell rows, F realised: none. The only refutations known need t > aleph1.

**NSVs.**
- G0 F.
- G1 both: T in 6b; F in 7a.
- G2 unknown.
- G3 both: T in 6; F in 8.
- Cell rows, T realised (REALISED, PROVED HERE): cell 6 plain S and power S (random reals over Model 6), and cell 6 plain T (random reals over 6b).
  - A family Z of the ground separates P(A,C) for every ground club, and clubs of the extension contain ground clubs.
  - For the power row, add k random reals with cf k = omega1 and k^omega = k (`exists_ctm_random_over_martin_large_power` with Model 6 as ground). NSVs needs d_cl(omega1) <= c, which holds there because the ground family still club-dominates.
- Cell rows, F realised: all the FS, homogeneous and power models of 2.4.

**TC.**
- F by ZFC: G0, Pw, and every row with b > aleph1 or cov(N) = c whenever c = aleph2.
- F realised in many Cb1 plain and Q rows (by b = c or cov(N) = c): cells 7 (A), 9 (9b), 11P (9).
- T realised only in cell 8 plain T (Model 2, LEAN).
- Unknown in cells 3, 4, 8 (except plain T), 10, 11, 12, 12P for the plain and Q rows with b = cov(N) = aleph1, and in G3 with c > aleph2 (Model 10).

**Tr.**
- G0 F.
- G3 both: T in 12 (REALISED-LEAN). F: V^P over Model 12 (3.3), LEAD.
- G1: T in 4.6 without the final forcing, LEAD. F: none known.
- G2 unknown.
- F realised (REALISED) by Cohen reals or by the Laver property over CH:
  - cell 8 power T, plain T (5b; 2, 3);
  - cell 2B, four non-Q rows (Mathias);
  - cell 6B, four non-Q rows (Laver);
  - cell 10, four non-Q rows (Miller);
  - cell 12, all six rows (partition posets and the Judah-Shelah coding have the Sacks property, and the final tree forcing adds no reals);
  - cell 12P, all six rows (Sacks; the partition-preserving coding has the Sacks property);
  - cell 4, four non-Q rows, by the aleph1-generated P-point, which is PUBLISHED (not read).
- T in Cb2: cell 1 plain T and plain S (4.6), LEAD.
- The rest is unknown: the random-real rows and the others in 9.5.

### 9.2 Variants in the MA(aleph1) row (G3)
| Variant | OCA | OCA(aleph1) | NSV | Tr | Status |
|---|:-:|:-:|:-:|:-:|---|
| Model 12 | T | T | F | T | REALISED-LEAN |
| V^P over Model 12 (3.3) | F | T | F | F | LEAD (3.3) |
| Model 6 | F | F | T | ? | REALISED (Lean model; OCA by 2.3) |
| Model 8 with an (omega2,omega2)-gap | F | T | F | ? | LEAD, see below |
| Section 4 model | T | T | F | T | LEAD (4.5) |

OCA and NSV cannot both hold under MA(aleph1) (2.3).

*Model 8 with a gap.*
- Interleave with the Model 8 iteration, at cofinally many stages g < omega2, the sigma-centred poset that adds a pair (f_g, h_g): f_g eventually above all earlier f's, h_g eventually below all earlier h's, and the pair is not separated by any real of the stage. The generic pair oscillates against each old function, so a real h with f_g <=* h <=* h_g fails for some generic choice.
- This gives an (omega2,omega2)-gap in omega^omega, and OCA refutes such gaps (Todorcevic; PUBLISHED, not read). OCA(aleph1), MA(aleph1) and not NSV come from Model 8.
- PROVED HERE* modulo the cited theorem. It needs a new step type in the Model 8 bookkeeping.

*Tr = F without large cardinals.* Shelah-Steprans, "Martin's axiom is consistent with the existence of nowhere trivial automorphisms" (PUBLISHED, not read). It would need Shelah's oracle chain condition in Lean.

### 9.3 NSV in Models 11 and 11a
**Attempt 1: one step, then limits.**
- *Lemma A. PROVED HERE.* If Q is sigma-closed, then "P(A,C) is ccc for every club C" survives Q. Given names for an uncountable antichain and a club, build in V a decreasing omega1-sequence (p_v) with countable limits: p_v decides the v-th member a_v of the antichain, and p_{v+1} decides a point alpha_v of the club above all ordinals used so far. Then (a_v) is an uncountable antichain in V for the ground club D = closure of the alpha_v. Each a_v avoids D: the points alpha_u (u <= v) are forced into the club by p_v, and later points lie above the ordinals of a_v.
- *Lemma B.* Sigma-centred forcing preserves the same property: a sigma-centred poset times a ccc poset is ccc, and new clubs contain ground clubs.
- One Laver step is forcing-equivalent to a sigma-closed poset (adding ultrafilters U_t for the nodes) followed by a sigma-centred Laver-Prikry poset (PUBLISHED, not read). So one step preserves NSV for the ground tower.
- *Where it stops.* At CS limits of countable cofinality. Lemma A needs a single decreasing omega1-sequence, but conditions of P_delta are not closed under such sequences. Miyamoto's theorem covers Souslin trees because they are omega-distributive, and P(A,C) adds reals. I know no preservation theorem for "a fixed ccc poset of size aleph1 stays ccc" at CS limits.
- *Next.* Prove such a theorem for posets with a Knaster-type amalgamation: P(A,C) from 2.1 is probably Knaster; check this. The proof would replace the omega1-sequence by (N, P_delta)-generic sequences, using an analogue of Miyamoto's argument.

**Attempt 2: a guessing principle in the final model.**
- MHD Thm 6.6 gives diamond(A,B,E) in the Laver model for each Borel invariant with value aleph1. Candidates: cov(M), s, and the localisation invariant of the Laver property.
  - diamond(cov(M)) gives an eventually different guess, which is useless for serving tasks.
  - diamond(s) gives a set y that splits a set computed from f|d, but the construction of A_d does not know which steps carry tasks.
  - diamond(localisation) gives slaloms of width g(n) catching the task data; serving all g(n) candidates at a step is harmless.
- *Where it stops.* The task data at step k depends on the cut point n_k, which the construction chooses from earlier guesses, while F must output the data before the guess. Also the data (codes of conditions) is not bounded by a ground function, since Laver reals dominate, so the localisation diamond does not apply.
- *Next.* Choose cut points from a fixed ground sequence and code tasks by traces, whose number is at most 4^n. Then show that the compatibility argument of 2.1 survives when the q used comes from a ground countable set rather than from the antichain. This needs a transitivity step that I could not prove.

**Attempt 3: refutation.**
- Not NSV would need, for a tower A and a new club C, an uncountable family of conditions with U0(p_i) meeting U1(p_j) beyond k for all i < j. This is a Hausdorff-gap-like oscillation of the finite sets A_{c_{i+1}} \ A_{c_j}.
- I found no way to produce it from Laver reals.
- *Where it stops.* No dichotomy like OCA holds in the Laver model to force the oscillation.

### 9.4 The two-column principle in Models 3, 10, 13 and B
**Refutation attempts.**
1. *d = c instead of b = c* (13; and 10, where b = aleph2 and d = c).
   - The escape step needs only d: with fewer than d pairs (e_v, I_v), some increasing h has h not below e_v on I_v for every v (pass to e''_v(n) = e_v at the next point of I_v).
   - *It stops at* almost disjointness, which needs each new interval above fewer than c earlier ones, that is b.
   - Variants tried:
     - columns spread over an almost disjoint family X_i of column sets: this fails because E not in L may have its infinite-complement columns inside one X_j;
     - the ultrafilter order <=_U, linear with cofinality d under u < g: this fails because the intersections are only U-small, not finite, and the counting step of 2.7 needs finite intersections.
2. *Classes.* It suffices to make the index set a countable union of classes, almost disjoint within each class: any injection hits some class twice. For 10, blocks of length omega2 work by b = aleph2, but a class must have size c = aleph_{omega+1}.
   - *It stops at* the existence of a <*-chain of length c with the escape property. Next: decide whether Model 10 (posets of size aleph1 only) has <*-increasing chains of length aleph3.
3. *cov(M) = c with graphs* fails (2.7).

**Proof attempts (TC true).**
1. *13 and B: the Cohen symmetry argument* (`Forcing/CohenSymmetry`).
   - The Delta-system works for aleph2 countable supports under CH, there are aleph1 isomorphism types, and amalgamation works: conditions on R u S_1 and R u S_2 with disjoint S_1, S_2 that agree on R combine coordinatewise in a CS iteration of Sacks or Miller forcing.
   - The trace sets E_c = {n : some condition with R-part in G|R forces n into the label-c set of the row} do not depend on the row, by isomorphism. They contain every row, so they lie in L by the capture hypothesis, and E_A cap E_B is nonempty.
   - *It stops at* density. The witnesses with R-part in G need not be compatible with a given condition p on the row coordinates, and the rows of a test can meet supp(p). The Cohen proof handles this with `Twins` and `Thinning`.
   - *Next.* A fusion version of Twins: for a name with support R u S and a condition p, find p' <= p that decides membership "uniformly over R" (Sacks: a pure-decision lemma along fusion sequences). Then rerun `Thinning`.
2. *3: the Cohen argument with aleph_{omega+1} coordinates.*
   - The Delta-system lemma fails: there are aleph_{omega+1} countable subsets of aleph_omega that are pairwise almost disjoint, with no Delta-subsystem of that size.
   - Second attempt: replace the countable root by finite pairwise overlaps, using the Brian-Dow almost disjoint family psi.
   - *It stops at* amalgamation, which needs the conditions to agree on the finitely many shared coordinates. The values there come from different rows, and isomorphism types over a finite set give aleph_omega types, too many to pigeonhole into aleph_{omega+1}.
   - *Next.* Use the sage Davies tree to bound types inside each M_{alpha+1} \ M_alpha.
3. *10.* Model 10 is a bookkeeping iteration with no homogeneity, so no symmetry argument applies. With MA(aleph1) one could try to force the independent subfamily inside the model, but TC needs c-many rows at once.

### 9.5 Tr in the random models (9 to 9e, A, A1)
Brian-Dow (2603.07214, Question 3.4, read) ask about the measure-algebra extension of a CH model, for aleph2 or more random reals. That covers 9 and 9a directly. 9b, 9c (random over Cohen), 9d, 9e (random over sigma-centred iterations) and A, A1 (FS iterations of random forcing, which add Cohen reals at limits) are not covered, and I found nothing on them.

**Attempt 1 (Shelah-Steprans: slaloms).**
- A random real in the product of the f(n)! lies in a ground slalom of width g(n) on an infinite set X with probability at most the product of g(n)/f(n)! over X, which is 0.
- So d_{f!,g}(F) = c for every filter F generated by a tower, in every model where cov(N) = c, including all random models here.
- Lemma 4.1 of Shelah-Steprans is unusable in these models.

**Attempt 2 (gap filling, the Cohen method).**
- A random real x over M splits every infinite ground set, so it realises the trivial gap over M cap P(N). Its image can be any real random over the model of Phi. This one-step extension works.
- *It stops at* the next reals of M[x], which are Borel functions h(x). For the Shelah-Steprans recursion each must cut the algebra generated so far in an (omega,omega)-gap over a countably generated algebra. I could not prove this for random extensions, and the "near saturation" of the aleph2-Cohen model that drives it has no known random analogue.
- *Next.* Show that for h(x) with x random over M, the ideal {d in <M, x> : d almost inside h(x)} is countably generated over M. Try first h(x) = a union of ground intervals indexed by x, where it holds trivially.

**Attempt 3 (Tr true).**
- OCA fails in all these models (b = aleph1, or NSV without NSVs), so 3.1 is unavailable.
- Farah-Shelah obtain Tr with random reals added cofinally, from a measurable cardinal, together with other posets.
- *Next.* Read their paper and check whether their lifting argument applies to the plain measure algebra. If so, Tr in 9 would follow from a measurable cardinal (a LEAD until the measurable and the argument are in Lean).

**Model A.** FS iteration of random forcing adds Cohen reals at limits of countable cofinality. But the reals added at successor steps are random, not Cohen, so the Shelah-Steprans recursion meets the obstacle of Attempt 2 at every successor stage.

### 9.6 Remaining attempts
- **OCA(aleph1) => b > aleph1.** Suppose b = aleph1, and take a <*-increasing unbounded sequence of increasing functions, f_a (a < omega1). Colour pairs: open if they are pointwise incomparable.
  - *Case 1, a countable cover by pointwise chains: done (PROVED HERE).* A pointwise chain inside a <*-chain is pointwise increasing, hence eventually constant in each coordinate, hence bounded. A countable union of bounded families is bounded, a contradiction.
  - *Case 2, an uncountable pointwise antichain H: open.* It stops at finding two comparable members. With an elementary submodel N, delta = N cap omega1 and eta >= delta, each member of H in N is below f_eta beyond some n(xi), but agreement below n(xi) is not controlled.
  - *Next.* Choose H inside an "everywhere unbounded" condensation, where every node has extensions with unbounded values. Then find xi in N whose first n(xi) values lie below those of f_eta, using elementarity to choose the node first.
- **OCA in G2 (the mixed iteration).** The mixed iteration keeps a filling function f. I tried to refute OCA(aleph1) from a filling function, colouring pairs of the functions f(xi, .) by "differ at some n where they both hit below n". Neither alternative of OCA gave a contradiction. In the other direction, the posets of 4.4 might keep f filling, but I have no proof.
  - *Next.* Check whether the finite K0-homogeneous posets of 4.4 preserve filling functions, by the argument used for sigma-centred posets in `universe-combinations.md`.
- **OCA with 2^aleph1 > c (Cb2 power rows).**
  - Diamond on omega2 gives 2^aleph1 = aleph2, so the iteration of section 4 cannot start from a ground with 2^aleph1 > aleph2.
  - Raising 2^aleph1 afterwards by a Suslin algebra of size aleph3 would preserve OCA (Farah, Lemma 1), but I do not know whether such an algebra raises 2^aleph1.
  - *Next.* Replace diamond by a guessing principle on S' with aleph2 guesses at each point, valid in L[Add(omega1, aleph3)].
- **Tr in 6, 6b, 7a, 7b (dep).**
  - The Shelah-Steprans recursion needs every new real to cut an (omega,omega)-gap. Mathias-Prikry reals cut omega1-gaps (they are pseudo-intersections of aleph1-generated filters), so it stops.
  - OCA fails in these models, so 3.1 does not apply either. Forcing with P afterwards would refute Tr, but P is distributive only under PFA-like reflection.
  - *Next.* Build P-generic chains inside the iteration with diamond, as in 3.3 with the PFA step replaced by guessing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
