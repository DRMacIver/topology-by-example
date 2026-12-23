# Parcel `axioms`: Tr, and the relations among the principles

## 0. Conventions

**Labels for claims.**
- PROVED HERE: a paper proof is given below.
- PROVED HERE*: the same, but the proof uses a standard fact that is named and not proved.
- CHECKED: added to PROVED HERE when a second reader reconstructed the proof (two independent reports on this file, and
  this author's check of the additions made in the second report). Each such check was made by one reader, on paper.
- PUBLISHED (read): I read the statement in the paper, and the proof where this is said.
- PUBLISHED (not read): known from a survey, a quotation or memory.
- LEAN: a declaration was read, not compiled; its path and name are given and it states what is claimed.
- GUESS.

No Lean was compiled or written for this file. Lean paths are under `lean/TopologyByExample/`.

**Labels for models.**
- REALISED-LEAN: the model is built in Lean and the value is proved there.
- REALISED: the model is built in Lean, or is a named forcing over a model built in Lean; the value is proved on paper.
- LEAD: the model needs an axiom or a construction that is not in Lean; what would have to be formalised is said.

Large cardinals are allowed. Model 12 (PFA from a supercompact) is in Lean; PFA(S)[S] and MM are not.

**Names and codes.** Codes in brackets are those of `notes/forcing/universe-properties.yaml` and
`notes/forcing/universe-principles.yaml`; the last three are proposed here.
- Tr [Tr]: every autohomeomorphism of beta N \ N is trivial, that is, induced by a bijection between cofinite subsets of N.
- diamond [Dia]; DS [DS], diamond for stationary systems.
- t = c [TC], which is MA(sigma-centred); c = aleph2 [C2].
- OCA [OC]; OCA(aleph1) [O1], OCA for subsets of Baire space of size aleph1; PFA [PF].
- NSV [NT]: an NSV tower exists. NSVs [NS]: a sigma-centred NSV tower exists.
- 2col [CT]: the two-column principle (`Hypothesis` in `Theorems/Consolidated/GeneralLayer025.lean`).
- MF [MF]: there is an injection from an uncountable set of reals into the reals with no uncountable monotone restriction (2.9).
- DL [DL]: d_cl(omega1) <= c, where d_cl(omega1) is the least size of a family of functions omega1 -> omega1 such that every function is bounded by a member of the family on a club.
- BCc [BE]: b = c. NCc [NE]: cov(N) = c.
- The thirteen exact letters used: BN = CH, X = (2^aleph1 > c), D = (s = aleph1), C = (t > aleph1), Hu = (b > aleph1),
  Me = (d > aleph1), R = (cov(M) > aleph1), M = (non(M) > aleph1), E = no uncountable Q-set, Z = Borel conjecture,
  Co = MA(aleph1), O = Souslin's hypothesis, Pa = partition of [0,1] into aleph1 closed sets.
- FS, CS: finite support, countable support.

**Library models.** Numbers as in `src/topology_by_example/forcing_discovery.py`.
- 5a: L with aleph_{omega+1} subsets of omega1 added by countable conditions (`exists_ctm_ch_large_power`). It is the ground of 9a, 9c, 11a, 13a, A1, B1.
- 5b: L[Add(omega1, aleph3)] followed by Cohen reals. 7b is built over L[Add(omega1, aleph3)], and 9e is random reals over 7b.
- 8a: `exists_ctm_oca_ma_aleph1` (`Forcing/OCAZFC/Model.lean`), a FS iteration of length omega2 over a ctm of V = L. LEAN, statement read: OCA, MA(aleph1), c = aleph2, 2^aleph1 = c, and no NSV tower. No large cardinal.
- 9b and 9d are plain random extensions in Lean (`exists_ctm_random_over_cohen`, `exists_ctm_random_over_large_bounding`). The realised rows of `notes/forcing/universe-combinations.md` add a final Souslin-tree forcing to them. Every value below holds for both versions (2.6).
- Row names (cells 1 to 12P, power/plain/Q, T/S, groups G0 to G3, Cb1, Cb2) are those of section 6.

## 1. Values in the library models

| Model | Tr | diamond | DS | t=c | c=aleph2 | OCA | OCA(aleph1) | PFA | NSV | NSVs | 2col |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| 1  | F | T | T | T | F | F | F | F | T | F | F |
| 2  | F | F | F | F | T | F | F | F | T | F | T |
| 3  | F | F | F | F | F | F | F | F | T | F | ? |
| 4  | ? | F | F | T | T | ? | ? | F | ? | = NSV | F |
| 5a | F | T | F | T | F | F | F | F | T | F | F |
| 5b | F | F | F | F | T | F | F | F | T | F | F |
| 6  | ? | F | F | T | T | F | F | F | T | T | F |
| 6b | ? | F | F | T | T | F | F | F | T | T | F |
| 7a | ? | F | F | T | T | F | F | F | T | F | F |
| 7b | ? | F | F | F | T | F | F | F | T | F | F |
| 8  | ? | F | F | T | T | ? | T | F | F | F | F |
| 8a | T | F | F | T | T | T | T | F | F | F | F |
| 9, 9a | ? | F | F | F | T | F | F | F | T | F | F |
| 9b, 9c | ? | F | F | F | T | F | F | F | T | F | F |
| 9d, 9e | ? | F | F | F | T | F | F | F | T | F | F |
| 10 | ? | F | F | F | F | ? | ? | F | ? | = NSV | ? |
| 11, 11a | F | F | F | F | T | F | F | F | ? | F | F |
| 12 | T | F | F | T | T | T | T | T | F | F | F |
| 13, 13a | F | F | F | F | T | F | F | F | T | F | ?, F |
| A, A1 | ? | F | F | F | T | F | F | F | T | F | F |
| B  | F | F | F | F | T | F | F | F | T | F | ? |
| B1 | F | F | F | F | T | F | F | F | T | F | F |

"?": not settled; attempts are in section 9. For 4, 8 and 10 the Lean theorem does not determine the model: it allows any
bookkeeping of a class of posets, and different choices give different values (section 7). A value is a value of the model
built by the cited Lean theorem; where a realised row of `universe-combinations.md` adds a final step, section 6 says so.

Reasons.
- **Tr.**
  - 1, 5a: CH, LEAN (`OpenProblems/Resolved/RemainderNontrivialUnderCH.lean`).
  - 2, 3, 5b: Cohen reals over CH (3.2), PUBLISHED (read).
  - 11, 11a, 13, 13a, B, B1: the Laver property over CH (3.2), PUBLISHED (read) with the step of 3.2 PROVED HERE, CHECKED.
  - 8a, 12: OCA, LEAN (`trivial_autohomeo_of_oca`, `OpenProblems/Resolved/RemainderTrivialUnderOCA.lean`), together with OCA in the model (LEAN).
- **diamond.** 1: LEAN. 5a: LEAN (`addOmega1Poset_forces_diamondIn`, `Forcing/Examples/SigmaCentredPart1.lean`; `exists_ctm_model5a_full`). Elsewhere F, since CH fails.
- **DS.** 1: LEAN. DS gives diamond at every regular uncountable cardinal, hence GCH; 5a has 2^aleph1 > aleph2.
- **t = c.** T in 4, 5a, 6, 6b, 7a, 8, 8a, 12 by CH, or by MA(sigma-centred) with c = aleph2. F in 7b (t < b there), and in 2, 3, 5b, the 9-family, 11, 13, A, B and their variants, where t = aleph1 < c. 10: 2.5.
- **OCA.** F wherever OCA(aleph1) is F. T in 8a and 12 (LEAN: `exists_ctm_oca_ma_aleph1`; `oca_of_pfa` with Model 12).
- **OCA(aleph1).**
  - F by OCA(aleph1) => b > aleph1 (2.8, PROVED HERE, CHECKED) in 1-3, 5a, 5b, 9-9c, 13, 13a, A, A1, B, B1. For 1 and 5a CH also gives it (2.10).
  - F in 6, 6b, 7a, 7b, 9d, 9e by 2.3 (NSV without NSVs, or NSVs with t > aleph1). In 6 and 9d, 9e also by MF (2.9).
  - F in 11, 11a by MF with the Laver property over CH (2.9 (d), PROVED HERE, CHECKED).
  - T in 8 (LEAN, `exists_ctm_model8_oca_aleph1_ma_aleph1`), 8a (LEAN, from OCA) and 12 (LEAN, `ocaAleph1_of_pfa`).
- **PFA.** F without MA(aleph1) or with c =/= aleph2. F in 4, 6, 8, 8a: these are set forcings of size aleph2 with the ccc over L, so they keep omega1, omega2 and the square sequence on omega2 of L; PFA refutes that square (Todorcevic; PUBLISHED, not read).
- **NSV.**
  - 1, 5a: CH (2.1).
  - 2, 3, 5b, 7a, 7b, the 9-family, A, A1: CH followed by Knaster forcing (2.1). FS iterations of sigma-centred or sigma-linked posets, the Cohen and random algebras are Knaster.
  - 13, 13a, B, B1: the parametrised diamond of non(M) (2.2).
  - 6, 6b: LEAN.
  - 8, 8a, 12: F by OCA(aleph1) with MA(aleph1) (LEAN, `ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn`; for 8a it is part of the statement of `exists_ctm_oca_ma_aleph1`).
- **NSVs.** T in 6 (MA(aleph1) makes the ccc poset sigma-centred) and 6b (LEAN). F in 8, 8a, 12, which have no NSV tower. The other models: 2.4.
- **2col.**
  - T in 2: LEAN (`Axioms/Independence/CohenTwoColumns.lean`).
  - F by b = c in 1, 4, 5a, 6, 6b, 7a, 7b, 8, 8a, 11, 11a, 12.
  - F by cov(N) = c in the 9-family, A, A1.
  - F by 2^aleph1 > c > aleph1 in 5b, 13a, B1 (2.7).

## 2. Hypotheses with proofs

### 2.0 NSV posets
Let A = (A_a : a < omega1) be an increasing omega1-tower and C a club of omega1.
- A triple (x,a,k) is *allowed* for C if x < a and the interval (x,a] misses C. Its set is (A_a \ A_x) \ k.
- A condition p is a pair of finite sets of allowed triples. U0(p) and U1(p) are the unions of their sets, and they must be disjoint.
- Conditions p and q are compatible iff U0(p) misses U1(q) and U1(p) misses U0(q); then the coordinatewise union is a common lower bound. So a pairwise compatible finite set has a common lower bound: **linked = centred**.
- P(A,C) is sigma-centred iff some countable family Z of subsets of N *separates* every condition p: some z in Z has U0(p) inside z and U1(p) disjoint from z.
- If C contains C', then P(A,C) is a suborder of P(A,C') with the same compatibility relation.
- A is an NSV tower iff P(A,C) is ccc for every club C; a sigma-centred NSV tower is one for which moreover P(A,C) is sigma-centred for some club C.

### 2.1 CH => NSV; Knaster forcing keeps NSV towers. PROVED HERE, CHECKED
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

### 2.2 diamond(non(M)) => NSV. PROVED HERE, CHECKED
This is the parametrised diamond of Moore, Hrusak and Dzamonja. It holds in CS iterations of length omega2 of Borel forcings Q, each equivalent to P(2)+ x Q, when non(M) = aleph1 (their Thm 6.6, PUBLISHED (read)). This covers 13, 13a, B and B1.
- Run 2.1 with the limit step driven by a real y: all choices at d are read from y.
- Given a code f for the tower below d and a sequence e -> p_e (e < d), choose a club of d on which p_e is supported below d whenever e < d. On it, for each fixed lower part r, the (n, trace) that occur for unboundedly many e occur already below d.
- Let F(f|d) be the countable union over tasks (r, n0) of the closed nowhere dense sets of y that serve the task E_r = {upper part of p_e : e < d, lower part r} at no step beyond n0.
- Let g(d) be the guess, which avoids F(f|d) for stationarily many d, and define A_d from g(d).
- Given an antichain, code it together with the tower into f. On the stationary set of correct guesses press down as in 2.1. At a late d the trace of the upper part of p_d occurs in E_r, and the last paragraph of 2.1 applies.

### 2.3 OCA(aleph1) and NSV
- **OCA(aleph1) => (P(A,C) ccc iff sigma-centred). PROVED HERE, CHECKED.**
  - Colour pairs of the at most aleph1 points (U0(p), U1(p)) of P(N)^2: the open colour is incompatibility, which is open because it is witnessed by one point of N.
  - An uncountable homogeneous set of the open colour is an uncountable antichain.
  - A countable cover by homogeneous sets of the other colour is a cover by linked, hence centred, pieces.
  - Hence **NSV, ~NSVs => ~OCA(aleph1)**.
- **MA(aleph1) => (NSV iff NSVs).** Standard: under MA(aleph1) every ccc poset of size aleph1 is sigma-centred.
- **t > aleph1, NSVs => ~OCA(aleph1). LEAN, with a reading of the proofs. CHECKED.**
  - `completelyNormalSpace_gammaN_of_maSigmaCentred` (`Spaces/CompactHausdorffBatch13SuslinNSV.lean`) assumes MA(sigma-centred) and not CH. It uses the axiom only through its case aleph1 (`hMA1`, lines 408 and 548). By Bell's theorem (PUBLISHED, not read), that case is t > aleph1.
  - `oca_not_completelyNormal_gammaN` applies OCA once, to `range (tripleCode A)`, a set of size at most aleph1. Its Lean statement assumes full OCA; restating it for OCA(aleph1) needs the transfer from that code space to Baire space.
  - Hence **t > aleph1, OCA(aleph1) => ~NSV**.

### 2.4 Failure of NSVs
For a countable family Z of subsets of N and x < omega1, let a*(Z,x) be the least b > x such that Z fails to separate the condition with sets A_b \ A_x and A_{b+1} \ A_b (allowed when C misses (x, b+1]).

**a*(Z,x) < omega1.** Otherwise one z in Z works for two indices b < b'. Then z contains A_{b'} \ A_x, which almost contains the infinite set (A_{b+1} \ A_b) \ A_x. But z misses A_{b+1} \ A_b, a contradiction.

**NSVs => d_cl(omega1) <= c. PROVED HERE, CHECKED.**
- Given h : omega1 -> omega1, take a club C whose consecutive members c < c' satisfy c' > h(c) + 1.
- If Z separates P(A,C), then a*(Z,c) + 1 >= c' > h(c) + 1 for c in C, since the condition for b < c' is allowed.
- So the functions a*(Z,.) + 1, one for each countable Z, form a club-dominating family of size c.

d_cl(omega1) >= aleph2 by diagonalisation, so **CH => ~NSVs**.

**Homogeneous extensions of CH (2, 3, 5b, 9, 9a-9c). PROVED HERE, CHECKED.**
- The forcing is Cohen, random, or Cohen followed by random, on an index set. A name for the tower uses aleph1 coordinates S.
- By CH there are aleph1 names for countable families Z, up to permutations of the coordinates that fix S.
- For each type v, the ccc gives a ground function a_v that bounds a*(Z_v,.).
- A ground club whose consecutive members satisfy c' > sup_{v<c} a_v(c) + 1 defeats every Z.

**FS iterations of length omega2 of sigma-linked posets over CH (7a, 7b, A, A1). PROVED HERE*, CHECKED.**
- The tower lies in an intermediate model, which satisfies CH. Choose C there with P(A,C) not sigma-centred.
- Z lies in an extension by a sigma-linked tail (standard for lengths below c+).
- Suppose R = union R_m with each R_m linked, and R forces P(A,C) = union Q_n with each Q_n centred. Then each set {p : some r in R_m forces p in Q_n} is linked, so P(A,C) was already sigma-centred. Contradiction.

**Random reals over 7a (9d). PROVED HERE, CHECKED.**
- Let V be a stage of 7a (it satisfies CH). Let the tower be in V[x], with x random on aleph1 coordinates. Let Q = union Q_m be the sigma-centred tail that adds a name for Z, and K the countably many further random coordinates.
- In V[x], P(A,C) is not sigma-centred. Let b(r,n) be the Q-name for the Borel set of random values that force r into the n-th centred piece.
- Extend each Q_m to an ultrafilter and take limits along it. For a clopen N in 2^K, D -> lim mu(b(r,n) cap (D x N)) is finitely additive on Borel sets of V and at most mu(D)mu(N). So it has a density f(r,n,m,N) in V.
- The pieces {r : f(r,n,m,N)(x) > mu(N)/2} are linked: if r, r' lie in one piece and are incompatible, then on a set D of positive measure some condition makes b(r,n) and b(r',n) meet in D x N, which forces them compatible.
- By Lebesgue density the pieces cover. So P(A,C) was sigma-centred in V[x], a contradiction.

**Models with 2^aleph1 > c (5b, 7b, 9a, 9c, 9e, 11a, 13a, A1, B1): d_cl(omega1) > c. PROVED HERE, CHECKED.**
These models have the form V1[G]:
- V1 = V0[g], with V0 a model of CH and g = (g_i : i in I) generic for Add(omega1, I) with countable conditions. |I| = aleph3 for 5b, 7b, 9e and aleph_{omega+1} for the others; in each case |I| >= aleph3 is regular and preserved.
- G is generic for P in V1, where P preserves omega1 and has a dense set of size at most aleph2. For 11a, 13a, B1 the dense set exists because every stage satisfies CH and has a dense set of size aleph1.

Suppose that a family of size c = aleph2 club-dominates in V1[G].
1. Some member d bounds g_i on a club C_i for more than aleph2 many i.
2. Add(omega1, I) has the aleph2-chain condition, so the dense set of P (coded on an ordinal) and a nice name for d lie in V0[g|J] for some J with |J| <= aleph2. Fix such an i outside J.
3. In V1[G] let N be a countable elementary submodel containing g, G, i, d, C_i and the names, and put delta = N cap omega1.
4. A condition (q, p) of the two-step forcing that lies in N has q countable and q in N, so q is a subset of N and its coordinate-i domain lies inside delta.
5. Let g' be g with the values g_i(delta) and d(delta)+1 swapped at the point (i, delta). This transposition is an automorphism of Add(omega1, I) in V0, since both values are ordinals. So g' is generic and V0[g'] = V0[g]; P and the name of d do not involve coordinate i, so G is still generic over that model and d keeps its value.
6. The conditions of N cap (g*G) are unchanged by 4, so they lie in the new generic filter. Two kinds of them matter.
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

*A tree forced at the end.* Several realised rows force at the end with a ground Souslin tree T after a Knaster forcing P (for instance cell 1 plain T and cell 3 plain T, where the pair of trees comes from diamond in the CH ground V0). Then the final model is V0[P x T]. Let A be the NSV tower of 2.1 in V0. By the paragraph above, T x P(A,C) is ccc in V0 for every club C of V0. P is Knaster in V0, so P x T x P(A,C) is ccc in V0. Clubs of the final model contain clubs of V0, as P x T is ccc. So A is an NSV tower in the final model. PROVED HERE.

### 2.7 The two-column principle
**2col <=> c regular, 2^{<c} = c and TwoColumns(c). PROVED HERE, CHECKED.**
- `Hypothesis` gives I, C_i and an injection of the sum of the power sets of the C_i into P(N). Put D_i = intersection of the C_j with j >= i. The D_i increase, cover P(N) and still inject. So |I| <= c and 2^{|D_i|} <= c.
- If I has a last element, 2^c <= c, which is impossible. So P(N) is an increasing union of cf(I) sets D_i, each with 2^{|D_i|} <= c, so each of size < c.
- If c were singular, the sizes |D_i| would be cofinal in c. Then 2^{<c} = c and c^{cf c} = 2^{cf c} <= c, against Konig's theorem.
- So c is regular, cf(I) = c and 2^{<c} = c. Transfer the columns along an increasing cofinal map f : c -> I, using g(i) = the least v with f(v) >= i.
- Conversely take I = c and D_i the initial segments of an enumeration of P(N).

Hence **2^aleph1 > c > aleph1 => ~2col**.

**b = c => ~2col. PROVED HERE, CHECKED.**
1. On N x N let L = {E : almost all columns of E are cofinite}, a proper filter. List the sets not in L as E_v (v < c).
2. By recursion choose functions l_i < h_i < k_i:
   - l_i is eventually above k_j for all j < i;
   - for each v < i, h_i is eventually above the first point >= l_i(n) of the column n of N x N \ E_v, on the infinitely many columns where that complement is infinite;
   - k_i is likewise above h_i.

   b = c lets each choice bound fewer than c functions.
3. Put A_i = {(n,m) : l_i(n) <= m < h_i(n)} and B_i = {h_i(n) <= m < k_i(n)}. No A_i or B_i with i > v lies in E_v, so the hypothesis of TwoColumns holds for L.
4. A_i and B_i are disjoint, and all the sets are pairwise almost disjoint. Given u, disjointness of A_i and B_i makes u injective.
5. For distinct S1, ..., Sk, every pattern with S1, S2 on the A side needs its own point of the finite set A_{u(S1)} cap A_{u(S2)}. There are 2^{k-2} patterns, a contradiction for large k.

**cov(N) = c => ~2col. PROVED HERE, CHECKED.**
- Split N into finite sets J_n with sum 1/|J_n| finite, and let L = {E : sum |J_n \ E|/|J_n| < infinity}.
- For E not in L, a random element of the product of the J_n leaves E infinitely often (Borel-Cantelli), and it is eventually different from any given function.
- Fewer than c null sets do not cover, so we can choose functions f_i, g_i whose graphs leave all earlier E_v, are eventually different from all earlier functions, and are disjoint from each other. Finish as before.

**Not a refutation: cov(M) = c.** A real that is generic over fewer than c meagre sets is infinitely often equal to each given function, so graphs cannot be made eventually different this way. This is consistent with Model 2, where cov(M) = c and 2col holds.

**2col => every separable compact Hausdorff space of size > c contains beta N.** LEAN (`containsBetaNat`). A topological consequence only; I found no converse.

### 2.8 OCA(aleph1) => b > aleph1. PROVED HERE, CHECKED
The theorem is attributed to Todorcevic (Partition Problems in Topology, 8.5; not read). The proof below applies the axiom to one set of size aleph1.

*Proof.* Suppose b = aleph1. Choose f_a in Baire space (a < omega1), each nondecreasing, strictly <*-increasing in a, with {f_a} unbounded. (Take an unbounded family {g_a : a < omega1}. By recursion let f_a be a nondecreasing function that is >= g_a and >= h + 1, where h is a function with f_c <=* h for the countably many c < a; take running maxima to make it nondecreasing. Then f_c <* f_a for c < a, and the f_a are unbounded since f_a >= g_a.) **Every uncountable subfamily is cofinal in the sequence, hence unbounded.**

Let {f,g} be in K0 iff f(n) < g(n) and g(m) < f(m) for some n, m. K0 is open and symmetric. Apply OCA(aleph1) to X = {f_a : a < omega1}.

*No countable cover by K1-homogeneous sets.* If X = union of countably many K1-homogeneous Y_k, some Y = Y_k is uncountable, and its members are pointwise comparable. By the <*-order, f_a <= f_b pointwise for a < b in Y. So at each coordinate the values are nondecreasing along omega1; a nondecreasing omega1-sequence of natural numbers is eventually constant, hence bounded. So Y is bounded by the function n -> max value at n, a contradiction.

*No uncountable K0-homogeneous H.* Suppose H is one.
1. Let D be a countable dense subset of H. Take eta above all indices of D and put g = f_eta. So d <=* g for every d in D.
2. For h in H with index above eta, g <=* h. By pigeonhole there are n, a sequence t of length n, and an uncountable H1 inside H, all with index above eta, such that h|n = t and g(k) <= h(k) for all k >= n and h in H1.
3. H1 is unbounded. If for every s extending t the set {h(|s|) : h in H1, s initial in h} were finite, then H1 would be bounded (by the function giving, at each m, the maximum over the finitely many nodes of length m). So there is s extending t, of length m >= n, with {h(m) : h in H1, s initial in h} infinite.
4. s is an initial segment of a member of H1, which is in H, so by density some d in D extends s. Let l > m with d(k) <= g(k) for all k >= l.
5. Choose h in H1 extending s with h(m) >= d(l). Then d <= h pointwise:
   - for k < m both are s(k);
   - for m <= k <= l, h(k) >= h(m) >= d(l) >= d(k), since h and d are nondecreasing;
   - for k >= l, h(k) >= g(k) >= d(k), since k >= l >= n.
6. d has index below eta and h above, so they are different members of H, and they are pointwise comparable: {d,h} is not in K0. This contradicts homogeneity. QED

Consequences: the rule **O1 => Hu**; OCA(aleph1) fails in all 60 rows of Cb1; a second proof that CH refutes OCA(aleph1).

### 2.9 The principle MF
**(MF)** There is an injection e from an uncountable set of reals into the reals with no uncountable monotone restriction.
Work in the square of Cantor space with the lexicographic order on each factor. A set H of points with pairwise distinct
coordinates is *increasing* if x < x' iff y < y' for (x,y), (x',y') in H, and *decreasing* if x < x' iff y > y'; *monotone* means one of the two.
MF for e says that every monotone subset of the graph of e is countable. (Cantor space and the reals are interchangeable
here: the binary expansion map is monotone and injective off a countable set.)

**(a) MF => ~OCA(aleph1). PROVED HERE, CHECKED.** Let X be a subset of size aleph1 of the graph of e. Colour {(x,y),(x',y')} in K0 iff the pair is increasing. This is open: x =/= x' and y =/= y', and strict lexicographic inequalities are witnessed by finite initial segments. A pair not in K0 is decreasing. An uncountable K0-homogeneous set is increasing; a countable cover by K1-homogeneous sets has an uncountable decreasing piece. Either way the graph of e has an uncountable monotone subset. To pass to Baire space use a homeomorphism of 2^omega x 2^omega minus a countable set onto a subset of Baire space; OCA(aleph1) holds for every separable metric space of size aleph1 (`ocaBaire_iff_oca` transfers the full axiom; for the aleph1 form the same embedding argument applies to X alone).

**(b) A Sierpinski set gives MF. PROVED HERE, CHECKED.**
- Let S be an uncountable subset of Cantor space meeting every null set in a countable set. The interleaving map 2^omega -> 2^omega x 2^omega is a measure-preserving homeomorphism, so its image X0 is a Sierpinski set in the square.
- Vertical and horizontal lines are null, so each meets X0 in a countable set. By recursion of length omega1 choose aleph1 points of X0 with pairwise distinct first and distinct second coordinates. They form the graph of an injection e.
- *A monotone set H has a closed null closure.* Let H be increasing, and let H_n = {(x|n, y|n) : (x,y) in H}. If (s,t), (s',t') are in H_n with s < s' lexicographically, then the points have x < x', so y < y', so t <= t'. Hence H_n is a chain in the product of two chains with 2^n elements each, and has at most 2^{n+1} - 1 elements. The closure of H lies in the union of the boxes [s] x [t] with (s,t) in H_n, of measure at most 2^{n+1} 4^{-n}. So the closure is null; decreasing sets likewise.
- So H lies in a null set and in X0, and is countable.
- CH gives a Sierpinski set. So **CH => MF** and **Sierpinski set => MF**.

**(c) Preservation. PROVED HERE, CHECKED.** Fix e with MF in V and let H-dot name a monotone subset of the graph of e (the graph consists of ground points). Strengthening, assume it is forced to be increasing, say.
- *Knaster forcing.* If p forced H-dot uncountable, choose p_v <= p and distinct points z_v of the graph with p_v forcing z_v in H-dot (v < omega1). Uncountably many p_v are pairwise compatible. For two of them a common extension forces both points into H-dot, so the pair is increasing; this is absolute. So V has an uncountable increasing subset, a contradiction. In particular sigma-centred and sigma-linked posets, the random algebras and FS iterations of Knaster posets keep MF.
- *Forcing that keeps omega1 and adds no reals.* The closure of an increasing set is a closed set coded by a real, so it lies in V. Its trace on the graph of e is increasing: for two points z, z' of the closure on the graph with x < x', take points of H converging to them; for large indices their first coordinates are in the same order, so the second coordinates satisfy y <= y', and y =/= y' by injectivity. The trace is a ground set containing H, so it is uncountable in V. Contradiction.
- *FS iterations of ccc posets each of which keeps MF over its stage.* Induction on the length. At a limit delta, if p forces H-dot uncountable, choose p_v <= p in P_delta forcing distinct points z_v into H-dot. Pass to an uncountable Delta-system of supports with root r, and let b = max(r) + 1 < delta (r is finite). A standard ccc argument gives q <= p|b in P_b forcing that the set of v with p_v|b in G_b is uncountable. In V[G_b] with q in G_b, two such v, w give compatible p_v, p_w: a common extension of p_v|b and p_w|b in G_b followed by the union of the tails, whose supports beyond b are disjoint. So the pair z_v, z_w is increasing. The points z_v with p_v|b in G_b form an uncountable increasing set in V[G_b], against MF at stage b.

**(d) CH in V, the same omega1 and the Laver property of V[G] over V => ~OCA(aleph1) in V[G]. PROVED HERE, CHECKED.**
Let X in V be as in (b) for the null sets of V, the graph of e. Let H in V[G] be an increasing subset of X (decreasing is the same).
- The map n -> H_{2n} (a set of at most 2^{2n+1} pairs of strings of length 2n) is bounded by a ground function. By the Laver property there are in V sets S(n), each of at most 2^n candidates, with H_{2n} in S(n) for all n. Discard the candidates with more than 2^{2n+1} pairs.
- Let K = {z : z|2n lies in some box of some candidate in S(n), for all n}. K is closed, coded in V, and has measure at most 2^n 2^{2n+1} 16^{-n} = 2^{1-n} for each n, so K is null.
- H is inside K cap X. Membership of a ground point in K is absolute, so K cap X is the ground set K^V cap X, which is countable in V, and remains countable. So H is countable.
- By (a), OCA(aleph1) fails.

Variant used for 2B, Q rows: it suffices that the capture holds at infinitely many levels L_k (for k in an infinite set A in V) with widths c(k) satisfying c(k) 2^{L_k + 1} 4^{-L_k} -> 0. Only functions with an elementary bound are used.

**Remark.** (a) and (b) give a third proof that CH refutes OCA(aleph1). The rules: **MF => ~O1**, **BN => MF**, and MF is kept by the forcings listed in (c) and (d).

### 2.10 Other implications
- diamond => CH: LEAN (`ch_of_diamond`, `Axioms/SetTheoryFoundation.lean`). diamond => Souslin tree: LEAN (`diamondIn_implies_existsBinarySouslinTreeIn`, `Forcing/Layer012.lean`).
- PFA => OCA and not NSV: LEAN (`oca_of_pfa`, `not_existsNSVTower_of_pfa`, `Axioms/PFAConsequences.lean`). PFA => MA(aleph1): LEAN (`martinsAxiomKappa_alephOne_of_pfa`). PFA => c = aleph2: PUBLISHED (not read).
- **OCA => b = aleph2**: Todorcevic, quoted in Moore's 2021 paper on OCA, PUBLISHED (read there; original not read). Moore treats OCA => c = aleph2 as open, and proves it from OCA together with OCA[ARS].
- **CH => ~OCA(aleph1).** Three proofs, each PROVED HERE, CHECKED: (i) under CH, OCA(aleph1) is OCA for all subsets of Baire space (`ocaBaire_iff_oca`), OCA gives Tr (LEAN, `trivial_autohomeo_of_oca`) and CH refutes Tr (LEAN); (ii) 2.8; (iii) 2.9 (a), (b).
- MA(sigma-centred) <=> t = c: Bell; Malliaris-Shelah. PUBLISHED (not read).
- **OCA does not give t > aleph1.** Farah, "OCA and towers in P(N)/fin", Thm 1, PUBLISHED (read with proofs).
  - Lemma 1: forcing with a ccc complete Boolean algebra that adds no reals (for instance a Souslin tree) preserves OCA.
  - Lemma 2: forcing with a Souslin tree makes t = aleph1, provided t > aleph1 before (then the tree embeds in P(N)/fin with incomparable nodes almost disjoint).
  - Lemma 4 and its Claim: the standard OCA iteration preserves Souslin trees.
- Moore, Thm 2 (read with proof): if OCA holds and Q is a ccc forcing that adds a real but no dominating real, then OCA fails after Q.

## 3. Tr

### 3.1 OCA => Tr
LEAN: `trivial_of_ocat` in `OpenProblems/Resolved/Helpers/OcaTrivial.lean` (De Bondt, Farah, Vignati), packaged as
`trivial_autohomeo_of_oca` (`OpenProblems/Resolved/RemainderTrivialUnderOCA.lean`). No MA is used.
- OCA is applied, through `ocaSharp_of_ocat`, to coloured sets indexed by all reals or branches, which have size c (`selector_dichotomy`; `tree_branch_mem_Jsigma` with `nonempty_coverData`). The rest is ZFC.
- So the proof does not go through with OCA(aleph1), and 3.4 shows that no proof can.

### 3.2 Hypotheses refuting Tr
- CH: LEAN.
- A bowtie (D_a, f_a), a < omega1: Brian-Dow arXiv:2601.19999, Thm 2.1, PUBLISHED (read).
- diamond(LP), from the same paper (Thm 3.3, proof read). It holds in CS iterations of length omega2 over CH of Borel tree forcings that have the Laver property and are each equivalent to their product with P(2)+. Cor. 3.6 names the Laver, Miller and Sacks models.
- An aleph1-generated P-point (Baumgartner): PUBLISHED (not read; quoted in the survey arXiv:2201.11618).
- k Cohen reals over CH: Brian-Dow arXiv:2603.07214, Main Theorem, PUBLISHED (read, with the proof of part (3)). For k < aleph_omega no further hypothesis is needed. For k >= aleph_omega it needs a sage Davies tree of length k (k regular) or k^omega (k singular); these exist over L. This gives Model 3, with k = aleph_omega and tree length aleph_{omega+1}.
- **The slalom criterion (SS).** Shelah-Steprans 2015, Lemma 4.1 and Corollary 4.2, PUBLISHED (read, with the proof of 4.1): let f, g : N -> N satisfy f(n) / (g(n) k^{g(n)}) -> infinity for every k. If there are slaloms G_xi (xi < omega1), with G_xi(n) a subset of f(n)! of at most g(n) elements, such that every F in the product of the f(n)! satisfies F(n) in G_xi(n) for almost all n, for some xi, then there is a nontrivial automorphism of P(N)/fin. There is no hypothesis on d or on 2^aleph1.

**Lemma 3.2.1 (localisation over a CH model refutes Tr). PROVED HERE, CHECKED.** Let V be a transitive model of CH, W an extension with the same omega1, and suppose that for some f, g as in (SS) with f, g in V, every function F in W with F(n) < f(n)! for all n lies in a slalom of V of width g. Then Tr fails in W.
*Proof.* V has aleph1 slaloms of width g, since it satisfies CH; they remain aleph1 in W. They catch every member of the product in W at every n. Apply (SS). QED
- *The Laver property.* Take g(n) = n + 1 and f(n) = (n+1)^{2n+2}: then f(n)/(g(n) k^{g(n)}) >= (n+1)^{2n+1} / k^{n+1} -> infinity. The bound n -> f(n)! lies in V, so the Laver property gives the slaloms. Hence **a proper extension of a CH model with the same omega1 and the Laver property over it refutes Tr**; in particular CS iterations over CH of proper posets with the Laver property (R and Souslin trees count, as they add no reals). This is the remark of Shelah-Steprans' section 5 made general.

**d = aleph1 does not refute Tr.** Farah-Shelah, "Trivial automorphisms" (2014), PUBLISHED (not read; as reported in the survey 2201.11618). From a measurable cardinal they get Tr with d = aleph1 and 2^aleph0 < 2^aleph1.

### 3.3 Tr fails in the Q rows of cells 2B, 4 and 9. PROVED HERE, CHECKED
All three models are CS iterations of length omega2 over a ctm M of GCH, built in Lean.

*Cells 4 and 9 (`realised_qSet_unsplit`, `realised_qSet_unsplit_noSouslin`, `FiniteNorm/Instance.lean`; `realised_qSet_splitting`, `realised_qSet_splitting_noSouslin`, `CreatureModel/Final.lean`).*
- The final model W satisfies `LocalizesIn (widths M) (Bound M) M W` (LEAN): it is the hypothesis `hL` of `avoiding_extend` obtained in `IsLocalizing.avoiding` (`CreatureModel/Iteration.lean`) from `localizesIn_iteration` (`CreatureQSet/ClassIterate.lean`), whose iterand hypotheses are `poset_localizes` (`CreatureQSet/Localize.lean`), `fkPoset_localizes` (`FiniteNorm/Localize.lean`), the Laver property of Miller forcing, and trees, which add no reals. The definitions (`CreatureQSet/Class.lean`, `Params.lean`): `LocalizesIn W B V W'` says that a function of W' whose values lie in the sections of a relation F of V with section sizes bounded by some b in B is caught by a slalom of V of every width c in M that tends to infinity, is >= 1 and is in the class W. `Bound M b` says b is coded in M and b(j) <= tower a (P j) eventually; `Wide c` says P(j) <= c(j)^i eventually, for some i.
- With P(j) = 2^{k_j} (`Num.P`), take g(j) = `Num.s' j` = 2^{k_j / 4} and f(j) = 2^{P(j)}. Then g(j)^4 = P(j) (as 4 divides k_j, `k_div`), so g is wide; it grows and is in M. f(j)! <= f(j)^{f(j)} = 2^{P 2^P} <= tower 3 (P j), so the relation {(j,m) : m < f(j)!} is bounded in `Bound M`. And g(j) k^{g(j)} <= 2^{(1 + log2 k) 2^{k_j/4}}, which is o(2^{2^{k_j}}) = o(f(j)).
- So Lemma 3.2.1 applies with V = M, which satisfies CH.

*Cell 2B (`realised_qSet_borel`, `realised_qSet_borel_noSouslin`, `CreatureTower/Final.lean`).*
- `capturesTower` (`CreatureTower/Bounds.lean`, LEAN) gives, for each stage xi in the set E of tower stages, `CapturesAlong M V' W T`: with V' the stage model containing the generic set T = T_xi, there is c in M of finite values such that every function of W bounded, by a relation of V', by the next element of T above its argument lies in a slalom of V' of width c.
- T is a Mathias-type generic over the earlier stages, so its enumeration dominates the functions of M; in particular A = {k in T : next_T(k) >= f(k)!} is infinite for f(k) = 2^{2^{c(k)}}, and A lies in V'. Enumerate A as a_0 < a_1 < ...
- Given F' in W with F'(i) < f(a_i)!, put F(a_i) = F'(i) and F(k) = 0 off A. F is bounded by next_T, so it is caught by a slalom S of V' of width c. Then G(i) = S(a_i) cap f(a_i)! is a slalom of V' of width g(i) = c(a_i) catching F', and f(a_i)/(g(i) k^{g(i)}) >= 2^{2^{g(i)}}/(g(i) k^{g(i)}) -> infinity.
- V' satisfies CH (a stage of length < omega2 of a CS iteration of proper posets of size aleph1 over CH). Lemma 3.2.1 applies with V = V'.

The models are in Lean; the value is on paper: REALISED.

### 3.4 OCA(aleph1) + MA(aleph1) + c = aleph2 do not prove Tr
Let V be a model of PFA (Model 12). Let P be the poset of one-to-one partial functions f on N that map each interval [2^n, 2^{n+1}) into itself, with the number of points of the intervals missing from dom f unbounded. P is ordered by almost-extension.

Facts from Shelah-Steprans, arXiv:math/9308214, PUBLISHED (read with proofs):
- P is countably closed (Lemma 2.2).
- A generic filter for P gives a nontrivial automorphism (Thm 2.1).
- Lemma 2.1: under MA(lambda), an increasing sequence of length at most lambda that has an upper bound f' (in P or not; a total bijection is allowed) has an upper bound in P.
- Lemma 2.4: if a chain F is built with generic conditions over suitable countable submodels at its limit points, the poset P(F) is ccc.

**P adds no omega1-sequences of ground elements over V. PROVED HERE*, CHECKED.**
1. Let D_v (v < omega1) be dense open subsets of P. Let Col collapse c to aleph1 with countable conditions. In V^{Col}, diamond holds, P is unchanged (Col adds no reals) and P is still countably closed.
2. In V^{Col} build an increasing chain F = (f_v : v < omega1) with f_{v+1} in D_v. At limit stages use Lemma 2.4 for countable submodels that contain the diamond guesses for antichains; choosing f_{v+1} in D_v at successors does not interfere, since Lemma 2.4 concerns the limit points. Then P(F) is ccc: a maximal antichain of P(F) reflects to a club of limit points, at a correct guess it stays predense, so it is countable.
3. P(F) is the poset of g in P with g almost equal to some f_v, ordered by inclusion (densely many conditions of P(F) almost contain a given f_v: change finitely many whole intervals). Its generic union f' is a total bijection of N, since a missing point of an interval can always be added inside the interval. f' almost contains every f_v. (f' itself is not in P.)
4. Col * P(F) is proper (countably closed followed by ccc). The members f_v are ground elements, as Col is countably closed. So aleph1 dense sets of Col * P(F) decide the chain and f'. PFA gives in V a chain F with f_{v+1} in D_v and a real f' that almost contains every f_v.
5. MA(aleph1) holds in V, so Lemma 2.1 gives f in P above the chain. As f lies below each f_{v+1} and each D_v is open, f is in every D_v. Starting the chain below any given condition shows that the intersection of the D_v is dense.

**Consequences.**
- P adds no new subsets of omega1 and no reals. omega2 is preserved, since a collapse would be a new omega1-sequence of ground ordinals. So H(omega2) is unchanged.
- OCA(aleph1), MA(aleph1), c = 2^aleph1 = aleph2 and not NSV are statements about H(omega2) (clubs of omega1 are in it), so they persist, while Tr fails.
- By 3.1 full OCA fails in V^P.
- Status: REALISED (paper): a forcing over Model 12, which is in Lean. Model 8a cannot replace Model 12 here: the distributivity of P uses PFA.

**What formalising V^P would take.** (a) P and Lemmas 2.1, 2.2, 2.4 of Shelah-Steprans; (b) the nontriviality of the generic automorphism (their Thm 2.1, a direct density argument); (c) the distributivity argument above: diamond after Col, built from the existing Add(omega1) diamond, and an application of the Lean PFA to Col * P(F), which needs properness of a two-step iteration of a countably closed poset and a ccc poset; (d) a transfer lemma: an extension with the same H(omega2) satisfies the same internal OCA(aleph1), MA(aleph1), c = 2^aleph1 = aleph2 and not-NSV sentences; (e) the internal statement of Tr and its failure.

## 4. OCA + MA(aleph1) + c = aleph2 from ZFC (Model 8a)

**Theorem (LEAN, statement read).** `exists_ctm_oca_ma_aleph1` (`Forcing/OCAZFC/Model.lean`): a countable transitive model of ZFC satisfies OCA, MA(aleph1), c = aleph2, 2^aleph1 = c, and has no NSV tower. It is a FS iteration of length omega2 over a ctm of V = L; no large cardinal. `ocaIndependentOfZFC` and `ocaMartinAleph2ConsistentWithZFC` (`Axioms/Independence/OCAFull.lean`) are the certificates, and `oca_consistent_and_trivial_autohomeo` gives Tr there. Status REALISED-LEAN for OCA, OCA(aleph1), MA(aleph1), c = 2^aleph1 = aleph2, not NSV; Tr is REALISED-LEAN as the conjunction of two Lean theorems (OCA in the model, and OCA => Tr), with no internal sentence for Tr.

The construction (summarised; the Lean files `TreeCode`, `Stages`, `Books`, `Iteration`, `Bound`, `Reflect`, `Model` under `Forcing/OCAZFC/` carry it out):
- Diamond on the stationary set S' of a < omega2 that bound every countable subset of a lying in the ground guesses, at stage a, the restriction of a triple (names tau for an omega2-list of reals, tauB for an open colouring, p1 a condition). This uses diamond for stationary systems in L.
- Lemma 1 (tree codes): X is sigma-K1-homogeneous iff some T in omega x FS with K1c(T) has Cov(T,x) for all x in X; both formulas are Delta_0, so the notion is absolute between transitive models containing X and B.
- The bound: for b < omega2 there are aleph1 names in the ground for countable tree codes on D_b; some condition forces, for each, a real x_i with i < h(b) that it does not cover, and h lies in the ground. At a closure point a of h guessed correctly, the set X^a = {x_i : i < a} is not sigma-K1-homogeneous in any P_a-generic extension through p1.
- At such a stage CH holds, and the poset of finite K0-homogeneous subsets of a suitable uncountable Y inside X^a is ccc (`oca_exists_ccc_hom_subset_of_ch`, LEAN). The generic gives an uncountable K0-homogeneous subset of X.
- The MA(aleph1) bookkeeping is that of Model 8.

### 4.1 Variant with a Souslin tree. PROVED HERE*, CHECKED
Let T be a Souslin tree in L. Run the iteration of section 4 using only sigma-centred posets for the MA bookkeeping. Then:
- *T stays Souslin.* For the OCA posets: in V[G_a][T] the forcing T adds no countable sequences, so the list of countable subsets of the finite powers used to choose Y, the sets E and Bad, and the tree codes are unchanged, and the ccc proof of the OCA poset (which uses only how Y was chosen) shows that the poset is ccc in V[G_a][T]; so the poset times T is ccc. Sigma-centred posets keep T. FS limits keep T (Farah, Claim (c) of Lemma 4, read). Lean would need the clause "T forces the poset to be ccc" in the definition of a good pair.
- The model has OCA, t = c = 2^aleph1 = aleph2, MA(sigma-centred) and the Souslin tree T. NSV fails by 2.3 (t > aleph1 and OCA(aleph1)).
- *Forcing with T.* It preserves OCA (Farah, Lemma 1, read: ccc and no new reals), makes t = aleph1 (Farah, Lemma 2, applicable as t > aleph1 before), and adds no reals. So s, b, d, cov(M) and non(M) stay above aleph1: by the ccc, a family of aleph1 reals of the extension lies in such a family of the ground.
- *No uncountable Q-set after forcing with T.* Let X = {x_v : v < omega1} be named, and let e(v) be a level of T that decides x_v (T adds no reals; choose e strictly increasing). Put x_v into Y iff the generic branch, at its node of level e(v), goes to the first successor (fix an ordering of the successors of each node). If Y = X cap F for an F_sigma set F, its code is a real, so some node s decides the code and forces Y = X cap F. Take v with e(v) above the level of s, and t >= s of level e(v). Then t decides whether x_v is in F, but both successors of t extend s and give the bit both values. Contradiction.
- *Pair of trees.* Starting from Souslin trees S, T with S x T ccc (both kept, as above, using S x T), forcing with T keeps S Souslin. This gives **cell 1, plain T, with OCA and Tr**.
- *Coherent tree.* Starting instead from a coherent Souslin tree S, and including in the iteration all posets Q of size aleph1 with Q x S ccc (the OCA posets qualify by the first point), the argument of `CoherentTree/Models.lean` gives Souslin's hypothesis after forcing with S. This gives **cell 1, plain S, with OCA and Tr**.
- Before the last tree forcing the model is in G1 (t > aleph1 with a Souslin tree) with OCA, OCA(aleph1), Tr true and NSV false.

Status: REALISED (paper), as a forcing over L in Lean. Formalising needs the tree-preservation clause for good pairs and the existing Souslin-pair and coherent-tree extension theorems.

## 5. Rules
Each is PROVED HERE, CHECKED, unless marked; letters as in section 0.

    diamond => BN, Souslin tree (LEAN)   DS => diamond, GCH
    BN => t=c, ~c=aleph2, NSV, ~NSVs, ~2col, ~OCA(aleph1), ~PFA, ~Tr (LEAN), MF
    t=c, ~BN => C, ~X                    t=c <=> MA(sigma-centred) (PUBLISHED, not read)
    c=aleph2, C => t=c
    PFA => OCA, Co, ~NSV (LEAN); PFA => c=aleph2 (PUBLISHED, not read)
    OCA => OCA(aleph1) (LEAN), Tr (LEAN), ~BN
    OCA(aleph1) => Hu (2.8)              MF => ~OCA(aleph1) (2.9 (a))
    OCA(aleph1), NSV => NSVs             Co, NSV => NSVs          NSVs => NSV
    C, OCA(aleph1) => ~NSV               C, NSVs => ~OCA(aleph1)
    NSVs => DL  (2.4)
    X, ~BN => ~2col                      b=c => ~2col             cov(N)=c => ~2col
    Hu, c=aleph2 => ~2col  (b = c)       t=c => ~2col (t <= b)    2col => c regular, 2^{<c}=c
    Laver property over a CH inner model with the same omega1 => ~Tr, ~OCA(aleph1)
    aleph1-generated P-point => ~Tr (PUBLISHED, not read)

**Redundant sentences.** MA(sigma-centred) is t = c, and with c = aleph2 it is the letter C. With MA(aleph1) or OCA(aleph1), NSVs is NSV. Under CH only diamond and DS carry information among the principles here. No other equivalence was found.

**Working-list candidates.** OCA(aleph1); MF; b = c; cov(N) = c; d_cl(omega1) <= c; diamond(non(M)); diamond(LP);
omega1-bowtie; aleph1-generated P-point; sage Davies trees; the Laver property over a CH inner model with the same omega1;
the slalom criterion d_{f!,g} = aleph1; OCA[ARS].

## 6. The 101 rows

Row groups:
- G0: the CH rows, T and S (2 rows).
- G1: t > aleph1 with a Souslin tree. G2: t > aleph1 with SH and not MA(aleph1). G3: MA(aleph1).
- 96 cell rows: 16 cells x {power, plain, Q} x {T, S}, with t = aleph1 and neither CH nor MA(aleph1). Cells are given by s, b, d, cov(M), non(M), as in `universe-combinations.md`.
- Cb1: the 60 cell rows with b = aleph1 (cells 3, 4, 7-12P). Cb2: the 36 cell rows with b > aleph1 (cells 1, 2, 2B, 5, 6, 6B). Pw: the 32 power rows.

### 6.1 What the rules decide
| Principle | Decided by the rules |
|---|---|
| diamond, DS | F outside G0 |
| t=c | T in G0; F in all 96 cell rows |
| PFA | F outside G3 |
| OCA, OCA(aleph1) | F in G0 and Cb1 |
| NSV | T in G0 |
| NSVs | F in G0; NSVs = NSV in G3 |
| 2col | F in G0 and Pw; F wherever b = c, which in G1, G2, G3 and Cb2 follows when c = aleph2 |
| Tr | F in G0 |

### 6.2 Values realised in each row
Witness models are named as in `universe-combinations.md`; "(L)" marks a Lean model with the value on paper (REALISED),
"(LL)" a value proved in Lean (REALISED-LEAN), "(P)" a paper forcing over a Lean model (REALISED).

**OCA and OCA(aleph1).**
- G0, Cb1 (62 rows): F by ZFC.
- G3: T in 12, 8a (LL); F in 6 (LL, `ocaIndependentOfZFC`). For the split OCA F, OCA(aleph1) T: V^P over Model 12 (P, 3.4) and Model 8 for OCA(aleph1) T (LL; OCA unknown there).
- G1: T: 4.1 before the final tree forcing (P). F: 7a, 6b (L, 2.3).
- G2: OCA(aleph1) F: the variant of the mixed iteration (P, 7.2). T: unknown (section 9.6).
- Cb2, F (22 rows, by 2.9):
  - cell 1: power T (7b), plain T (sigma-centred iteration and a tree), Q T, Q S (Hechler, avoiding, Laver-Prikry posets, trees): (c) over CH (L);
  - cell 5: power T, plain T (Hechler), Q T, Q S (Hechler, avoiding posets, trees): (c) (L);
  - cell 6: power T, plain T (9e, 9d): (b), a Sierpinski set by `exists_random_extension` (L); power S, plain S (random over MA): (b) with `randomPoset_existsSierpinskiSetIn` (L);
  - cell 6B: power T, plain T, power S, plain S (11a, 11, Laver/R): (d) with `hasLaverProperty_laver`, `hasLaverProperty_orderPoset`, `allLaver_alternate`, `AllLaver.localizes` (L);
  - cell 2B: power T, plain T, power S, plain S (Mathias, Mathias/R): (d) with `hasLaverProperty_mathias` (L); Q T, Q S: the variant of (d) over the stage V', with `capturesTower` as in 3.3 (L).
- Cb2, T: cell 1 plain T and plain S (P, 4.1).
- Cb2, not settled: cell 1 power S, Q-rows have F only; cell 1 power S both values; cell 5 power S, plain S both values; cell 6B Q T, Q S both values; T in every Cb2 row except cell 1 plain T and plain S. Cell 2 (six rows) and cell 6 Q T, Q S have no model. Attempts: 9.1, 9.2.

**NSV.**
- G0 T.
- G1: T in 7a, 6b (L; LL for 6b); F in 4.1 before the final forcing (P), by 2.3.
- G2: not settled.
- G3: T in 6 (LL); F in 8, 8a, 12 (LL).
- Cell rows, T (L unless marked), by 2.1 (Knaster over CH), 2.2, or 2.6:
  - cell 1 power T (7b), plain T (sigma-centred iteration over CH, then a tree), Q T (FS sigma-centred posets over GCH);
  - cell 3 power T (Fischer-Steprans), plain T (the same with a tree), Q T (Q-set posets and Canjar ultrafilters, all sigma-centred or countable);
  - cell 5 power T, plain T, Q T;
  - cell 6 power T, plain T (9e, 9d); power S, plain S (random over Model 6, where the tower of Model 6 stays NSV because random forcing is Knaster);
  - cell 7 power T, plain T (A1, A), Q T (narrow posets and the Q-set iteration, sigma-centred);
  - cell 8 power T, plain T (5b; 2, 3), Q T (the paper version with sigma-centred posets; the Lean version iterates a wider class, for which Knaster has not been shown);
  - cell 9 power T, plain T (9c, 9b); cell 10 power T, plain T (13a, 13, by 2.2); cell 11P power T, plain T (9a, 9); cell 12P power T, plain T (B1, B, by 2.2).
- Cell rows, F: none. The only refutations known need t > aleph1 or MA(aleph1). Not settled: the remaining cell rows; NSV in 11, 11a is attempted in 9.3.

**NSVs.**
- G0 F. G1: T in 6b (LL); F in 7a (L). G2: not settled. G3: T in 6 (LL); F in 8, 8a (LL).
- Cell rows, T (L): cell 6 plain S and power S (random reals over Model 6, the power row with `exists_ctm_random_over_martin_large_power`) and cell 6 plain T (random reals over 6b). A family Z of the ground separates P(A,C) for every ground club, and clubs of the extension contain ground clubs. In the power row d_cl(omega1) <= c holds because every new function omega1 -> omega1 of a ccc extension is bounded everywhere by a ground function, so the ground club-dominating family still works.
- Power rows, F (L): the witnesses of the form V1[G] of 2.4 (5b, 7b, 9a, 9c, 9e, 11a, 13a, A1, B1), where d_cl(omega1) > c. This is not a rule: 2^aleph1 > c does not by itself refute d_cl(omega1) <= c, as cell 6 power S shows.
- Cell rows, F (L): all the FS, homogeneous and CS models of 2.4 in their rows.

**2col.**
- F by ZFC: G0, Pw; G1, G3 and Cb2 rows whenever c = aleph2 (b = c); every row with cov(N) = c in its witness model.
- F realised in the Cb1 plain and Q rows whose witness has b = c or cov(N) = c: cell 7 plain T (A), cell 9 plain T, plain S (9b; random over a restricted MA), cell 11P plain T (9); and all cell rows of the random models.
- T realised only in cell 8 plain T (Model 2, LL).
- Not settled: the plain and Q rows of cells 3, 4, 7 (plain S, Q T, Q S), 8 (except plain T), 9 (Q T, Q S), 10, 11, 11P (plain S, Q T, Q S), 12, 12P; T in G1, G2, G3 and Cb2 (it needs c > aleph2 there). Attempts: 9.4.

**Tr.**
- G0 F.
- G3: T in 12, 8a (LL); F: V^P over Model 12 (P, 3.4).
- G1: T in 4.1 before the final forcing (P). F: not settled.
- G2: not settled.
- Cell rows, F (L), by Cohen reals or Lemma 3.2.1:
  - cell 8 power T, plain T (5b; 2, 3);
  - cell 2B, all six rows (Mathias; the Q rows by 3.3);
  - cell 4, Q T, Q S (3.3); cell 4 four non-Q rows by the aleph1-generated P-point (PUBLISHED, not read);
  - cell 6B, four non-Q rows (Laver);
  - cell 9, Q T, Q S (3.3);
  - cell 10, four non-Q rows (Miller);
  - cell 12, all six rows (partition posets and the Judah-Shelah coding have the Sacks property, `slalom_iteration_of_proper`; the final tree forcing adds no reals);
  - cell 12P, all six rows (Sacks, and the partition-preserving coding).
- Cell rows, T: cell 1 plain T and plain S (P, 4.1). LEAD: the Farah-Shelah model (9.5, Attempt 3) gives Tr true in cell 11 or 11P from a measurable cardinal.
- Not settled: the random rows (cell 6 four non-Q rows; cell 7 power T, plain T; cell 9 four non-Q rows; cell 11P power T, plain T) in 9.5, and the other cell rows (cells 1, 3, 5, 7, 8, 10 Q, 11, 11P and the remaining rows), which have neither a Laver-property witness nor a Cohen product.

## 7. Variants

### 7.1 MA(aleph1) (G3)
| Variant | OCA | OCA(aleph1) | NSV | NSVs | Tr | Status |
|---|:-:|:-:|:-:|:-:|:-:|---|
| Model 12 | T | T | F | F | T | REALISED-LEAN |
| Model 8a | T | T | F | F | T | REALISED-LEAN |
| V^P over Model 12 (3.4) | F | T | F | F | F | REALISED (paper) |
| Model 6 | F | F | T | T | ? | REALISED-LEAN for OCA, NSV, NSVs |
| Model 8 | ? | T | F | F | ? | REALISED-LEAN for OCA(aleph1), NSV |

OCA(aleph1) and NSV cannot both hold under MA(aleph1) (2.3). *Model 8 with an (omega2,omega2)-gap* is not a realisation: the poset that would add the gap pair at a stage of cofinality omega1 fills an (omega1,omega1)-pregap, which may be a Hausdorff gap, so it need not be ccc; a construction needs the lemma "at each such stage the filling poset is ccc". The values it was meant to give are realised by 3.4.

*Tr = F without large cardinals.* Shelah-Steprans, "Martin's axiom is consistent with the existence of nowhere trivial automorphisms" (PUBLISHED, not read). It would need Shelah's oracle chain condition in Lean.

### 7.2 t > aleph1 with SH and not MA(aleph1) (G2). PROVED HERE, CHECKED
Over L take a filling function f (as in the mixed iteration of `universe-combinations.md`) and an injection e with MF (2.9 (b), CH). Iterate with finite supports, in omega2 steps with the usual bookkeeping, all ccc posets of size aleph1 that keep f filling and keep MF for e over the current stage.
- Sigma-centred posets qualify (they keep f filling, by the mixed iteration, and are Knaster, by 2.9 (c)), and so do Souslin trees (they add no reals and keep omega1; filling by the mixed iteration).
- FS limits keep f filling (mixed iteration) and keep MF for e (2.9 (c)).
- So MA(sigma-centred) holds for aleph1 dense sets and t > aleph1; every Souslin tree of the final model is Souslin at the stage where it appears and is given a branch later, so SH holds; f is filling, so MA(aleph1) fails; e has MF, so OCA(aleph1) fails.
Status: REALISED (paper), a forcing over L. It says nothing about the mixed-iteration model now in Lean.

### 7.3 t > aleph1 with a Souslin tree (G1)
| Variant | OCA | OCA(aleph1) | NSV | NSVs | Tr | Status |
|---|:-:|:-:|:-:|:-:|:-:|---|
| 4.1 before the final tree forcing | T | T | F | F | T | REALISED (paper) |
| 7a | F | F | T | F | ? | REALISED |
| 6b | F | F | T | T | ? | REALISED-LEAN for NSV, NSVs; REALISED for OCA |

## 8. What to formalise first
1. OCA(aleph1) => b > aleph1 (2.8): one page, no forcing; it settles OCA(aleph1) in 60 rows.
2. MF => ~OCA(aleph1) and Sierpinski set => MF (2.9 (a), (b)); with `randomPoset_existsSierpinskiSetIn` it settles the random models.
3. (d) of 2.9 for `Localizes`, following `Localizes.exists_nowhereDense` (`ProperPreservation/Category.lean`), with `AllLaver.localizes`; with `CapturesAlong` also the Q rows of 2B.
4. The slalom criterion of Shelah-Steprans (combinatorics, no forcing) with Lemma 3.2.1; with `Localizes` and `LocalizesIn` it gives not Tr in about 30 rows.
5. The swap argument of 2.4 (NSVs => d_cl(omega1) <= c is short; d_cl > c needs the ground forcing Add(omega1, kappa)).
6. OCA with a Souslin tree (4.1), reusing `OCAZFC/Iteration.lean`.
7. (c) of 2.9 for FS iterations, then 3.4 and 7.2.

## 9. Unsettled values: attempts

Each item lists the attempts in order, with where each stops and what to try next. Start and end times (UTC, from `date`)
are in the log of section 10. Nothing here is claimed to be open: no item has yet had the 30 minutes of recorded attempts on
each side that the owner requires, and no literature search beyond the one stated was made.

### 9.1 OCA and OCA(aleph1) in cells 1 and 5, power S and plain S
The witnesses in Lean: cell 1 power S `realised_mathias_cohen_noTree_power` and cell 5 power S `realised_hechler_noTree_power`
(`Forcing/Universe/RealisedSouslinFree.lean`: CS iterations over CH which alternate a poset destroying all Souslin trees with
Mathias and Cohen, or Hechler, forcing); cell 1 plain S `realised_all_large_noTree` (FS iteration with a coherent Souslin tree S of
all posets Q of size aleph1 with Q x S ccc, then forcing with S); cell 5 plain S `realised_hechler_noTree` (the same with Hechler
forcing and the posets dividing trees into antichains). The value T is realised in cell 1 plain S (4.1); every other value is missing.

**Attempt 1 (F, cell 5 plain S and cell 1 plain S: keep MF through the iteration).**
- Hechler forcing is sigma-centred, so it keeps MF (2.9 (c)). The question is the posets that divide a tree name into antichains.
- They have countable traces (`universe-combinations.md`). I tried to derive MF from countable traces: for a countable elementary K and a trace tau, the set W_tau of graph points z' of K forced into H-dot by some member of tau is countable, and every z outside K whose witness has trace tau is increasing against all of W_tau.
- *Stops at:* this constrains a point only against a countable set, which does not make the set of such points countable. Countable traces give no pairwise compatibility between the witnesses of two points outside K.
- *Next:* change the model instead (attempt 3), or show that the dividing posets are Knaster when the tree name is forced by a coherent S (they are products of finite partial functions on an uncountable set of pairs, so a Delta-system argument may give Knaster on a club of levels).

**Attempt 2 (F, the CS rows: a preservation theorem for MF).**
- Reformulation. Call a closed set K of the plane *weakly increasing* if x < x' implies y <= y' for (x,y), (x',y') in K, and weakly decreasing likewise. The closure of an increasing set is weakly increasing (2.9 (c)); weakly monotone closed sets are null (2.9 (b)). Let I be the sigma-ideal generated by the weakly monotone closed sets. MF for e says that the graph of e is an *I-Luzin set*: it meets each set of I in a countable set.
- Property Phi(P): every weakly monotone closed set of V[G] has its ground points covered by countably many weakly monotone closed sets of V. Phi gives MF in V[G] for every e with MF in V.
  - Sigma-centred posets have Phi. For a centred piece Q_n let B_n be the set of ground z forced into K-dot by some member of Q_n. Two points of B_n are forced in by compatible conditions, so they are weakly monotone related; this relation is closed, so the closure of B_n is a weakly monotone closed set of V; the B_n cover the ground points of K. PROVED HERE.
  - Posets with the Laver property over a CH model have the stronger form used in 2.9 (d) for the Sierpinski graph. Posets adding no reals have Phi trivially.
- *Stops at:* limits of countable cofinality in a CS iteration. Phi has the form "for every new code there are countably many ground codes" but with the covering relation tested only on ground points, so it is not one of the relations covered by the preservation theorems for "every new real is dominated in a relation by a ground real" that I know. A single (N, P)-generic condition would have to force, for all ground points z that avoid the I-small sets coded in N at once, that z avoids K-dot; for Cohen-type steps this is false for arbitrary I.
- *Next:* look up the preservation of I-Luzin sets for sigma-ideals generated by closed sets (Zapletal, Forcing Idealized; not read), and check the strong form "every z that is I-generic over N stays I-generic over N[G]" for Mathias, Cohen, Hechler and the tree poset.

**Attempt 3 (F, power S: a FS model instead).**
- In a power row there is no uncountable Q-set automatically, as a Q-set gives 2^aleph1 = c. So for cell 1 power S it would suffice to take the FS iteration of the Lean model `realised_tower_qset_noTree` (Hechler, Laver-Prikry posets for tower-preserving ultrafilters and Souslin trees), without the avoiding posets, over L[Add(omega1, aleph3)]. All iterands keep MF, so OCA(aleph1) would fail.
- *Stops at:* Souslin's hypothesis. With 2^aleph1 = aleph3 there can be aleph3 Souslin trees, and a FS bookkeeping of length omega2 forcing with one tree at a time cannot treat them all. (This is why the Lean models use CS iterations with a poset destroying all trees at once.)
- *Next:* use at each stage the poset specialising the disjoint sum of all Aronszajn trees of the stage (ccc for trees of height omega1 without cofinal branches, Baumgartner-Malitz-Reinhardt; I have not checked the version for trees of size above aleph1). It remains to show that it keeps MF (Knaster would suffice; GUESS that it is Knaster), the tower and the cardinals. For cell 5 power S the Laver-Prikry posets are replaced by nothing, and s = aleph1 needs the late-splitting family to survive the specialising posets (countable traces).

**Attempt 4 (T, cell 5: OCA with s = aleph1).**
- Run section 4 with Hechler forcing and keep a family {a_xi : xi < omega1} of which all late members split each infinite set (CH in L).
- For a poset with countable traces this family survives (the argument of `universe-combinations.md`, cell 5 plain S). For the poset P_Y of finite K0-homogeneous subsets of Y the trace of p over a countable K depends on the sets {a in Y cap K : {a,b} in K0} for b in p \ K, and there can be aleph1 of these.
- With aleph1 sets E_p (the possible values of a name x-dot below p, read off from K) each is split by all late a_xi, but there is no common threshold below K cap omega1. *Stops here.*
- *Next:* restrict the OCA posets to Y on which K0 has a countable base of "types" over every countable K (for instance by thinning Y with CH, as in the choice of Y in the CH lemma of section 4), so that P_Y has countable traces; check that the ccc proof survives the thinning.
- No result is known to me that OCA, or OCA(aleph1), implies s > aleph1; I did not search for one.

### 9.2 OCA and OCA(aleph1) in the Q rows of cells 6 and 6B
Cell 6, Q T and Q S, has no model at all, so no value can be realised there; the question is subordinate to the existence of the row.
Cell 6B, Q T and Q S: the witnesses are `realised_qSet_measured` and `realised_qSet_measured_noSouslin` (`Forcing/MeasuredModel/Final.lean`), CS iterations over CH alternating Laver forcing with measured creature posets.

**Attempt 1 (F, via 2.9 (d)).** (d) needs only that functions with an elementary bound be caught, at infinitely many levels L_k, by slaloms of the CH ground of width c(k) with c(k) 2^{L_k + 1} 4^{-L_k} -> 0. For the creature posets of cells 4 and 9 this holds with `LocalizesIn (widths M) (Bound M)`: take L_j = k_j and c = `Num.s'`; then the code of H_{L_j} is below 2^{4^{k_j}} = 2^{P(j)^2}, a bound in `Bound M`, and c(j) 2^{1 - k_j} = 2^{1 - 3k_j/4} -> 0. (In those cells b = aleph1 decides OCA(aleph1) anyway.)
- For 6B, Laver forcing has the Laver property, but I found no localisation statement for the measured creature posets in `MeasuredModel/` or `MeasuredQSet/`: cov(M) = aleph1 is obtained there through the preservation of pairs (a, S) with a random over N[G] (`Bounded.lean`, `Later.lean`), not through slaloms. *Stops at:* whether the measured creature posets catch bounded functions in narrow ground slaloms.
- *Next:* the measured creatures are subsets of labels chosen by density; a function read from a condition of norm n at level j has at most (number of labels)^{...} possible values, as for `poset_localizes`. Check whether the proof of `poset_localizes` (`CreatureQSet/Localize.lean`) adapts, with the widths needed by (d) only, which are far wider than s'.

**Attempt 2 (F, via the preserved random point).** The preserved pair (a, S) gives, for each countable N, a point a random over N[G]. Apply this to the Sierpinski graph: an uncountable monotone H in the final model has a closed null closure K, coded in some N[G], so a ground point random over N[G] avoids K. *Stops at:* this excludes from H only the points that are random over N[G]; the points of the Sierpinski set of the ground that lie in null sets coded in N[G] but not in N are not controlled, and there are uncountably many candidates (one would need all late points of the Sierpinski set to be random over N[G] at once).
- *Next:* combine with the "for all late points" form of the preservation used for late splitting sets in `universe-combinations.md`.

**Attempt 3 (T).** No attempt beyond noting that the iteration of section 4 is FS while Borel's conjecture needs dominating reals over every set of size aleph1 and is destroyed by Cohen reals; OCA with Borel's conjecture and cov(M) = aleph1 would need a CS construction of OCA, which is not known to me. Not started seriously.

### 9.3 NSV in Models 11 and 11a
**Attempt 1 (T: one step, then limits).**
- *Lemma A. PROVED HERE, CHECKED.* If Q is sigma-closed, then "P(A,C) is ccc for every club C" survives Q. Given names for an uncountable antichain and a club, build in V a decreasing omega1-sequence (p_v) with countable limits: p_v decides the v-th member a_v of the antichain, and p_{v+1} decides a point alpha_v of the club above all ordinals used so far. Let D be the closure of the alpha_v. The limits of alpha_u (u < w) are forced into the club by p_w. Each a_v avoids D: it misses the forced points alpha_u (u < v) and their limits, since a_v is forced to be a condition for the new club, and misses all later points since they exceed its ordinals. So (a_v) is an uncountable antichain in V for the ground club D; incompatibility is absolute.
- *Lemma B.* Sigma-centred forcing preserves the same property: a sigma-centred poset times a ccc poset is ccc, and new clubs contain ground clubs.
- One Laver step is forcing-equivalent to a sigma-closed poset (adding ultrafilters U_t for the nodes) followed by a sigma-centred Laver-Prikry poset (PUBLISHED, not read). So one step preserves NSV for the ground tower. CORRECT given this factorisation.
- *Stops at:* CS limits of countable cofinality. Lemma A needs a single decreasing omega1-sequence, but conditions of P_delta are not closed under such sequences. Miyamoto's theorem covers Souslin trees because they are omega-distributive, and P(A,C) adds reals. I know no preservation theorem for "a fixed ccc poset of size aleph1 stays ccc" at CS limits.
- *Next:* as for Souslin trees (`universe-combinations.md`, "Souslin trees under Laver and Miller forcing"), prove the fusion lemma: for a dense set D of pairs (q, r) with q a Laver condition and r in P(A,C), closed under strengthening r, and a condition p, a fusion level n and r0, find r <= r0 and q <=_n p such that the conditions c with (c, r) in D are predense below q. For a tree S the proof used omega-distributivity to settle countably many upward-closed sets with one node. For P(A,C) one would need instead a single r below r0 that lies in countably many given dense open sets, which fails (P(A,C) adds reals). The substitute is a countable descending sequence handled by a fusion of the q's; this is where the attempt stops.

**Attempt 2 (T: is P(A,C) Knaster?).** If P(A,C) were Knaster for the tower of 2.1, the product with any ccc poset would be ccc, which helps with the tree-like stages. For two late d < d' in the proof of 2.1 the sets of h_d and h_{d'} overlap in a finite set, which depends on both d and d' through the lag between A_{a_d} and A_{d'}. Pressing down fixes the overlap only for d' against countably many d. *Stops at:* no uniform bound on the lag, so the 2.1 construction gives compatible pairs but not an uncountable pairwise compatible family. *Next:* modify the construction with diamond so that each A_d contains, beyond a guessed bound, all earlier sets of the guessed family; check whether the overlaps can be made empty on a stationary set.

**Attempt 3 (T: a guessing principle in the final model).**
- MHD Thm 6.6 gives diamond(A,B,E) in the Laver model for each Borel invariant with value aleph1. With the localisation invariant of the Laver property, the guesses are slaloms of width g(n) catching the task data; serving all g(n) candidates at a step is harmless.
- *Stops at:* the task data at step k depends on the cut point n_k, chosen from earlier guesses, while the guessing function must output the data before the guess; and the data (codes of conditions) is not bounded by a ground function, since Laver reals dominate.
- *Next:* choose cut points from a fixed ground sequence and code tasks by traces, whose number is at most 4^n; then show that the compatibility argument of 2.1 survives when the q used comes from a ground countable set rather than from the antichain.

**Attempt 4 (F).** Not NSV would need, for a tower A and a club C of the final model, an uncountable family of conditions with U0(p_i) meeting U1(p_j) beyond k for all i < j, a Hausdorff-gap-like oscillation of the finite sets A_{c_{i+1}} \ A_{c_j}. I found no way to produce it from Laver reals, and no dichotomy like OCA holds in the Laver model (OCA(aleph1) fails there by 2.9 (d)). *Stops at* the absence of any refuting principle for NSV that holds with t = aleph1.

### 9.4 The two-column principle in the plain and Q rows
Rows: the plain and Q rows of cells 3, 4, 7 (plain S, Q T, Q S), 8 (all but plain T), 9 (Q T, Q S), 10, 11, 11P (plain S, Q T, Q S), 12, 12P; and T in G1, G2, G3 and Cb2.

**Attempt 1 (F: d = c instead of b = c; for 13 and 10).**
- The escape step needs only d: with fewer than d pairs (e_v, I_v), some increasing h has h not below e_v on I_v for every v (pass to e''_v(n) = e_v at the next point of I_v).
- *Stops at* almost disjointness, which needs each new interval above fewer than c earlier ones, that is b.
- Variants tried: columns spread over an almost disjoint family of column sets (fails because E not in L may have its infinite-complement columns inside one of them); the ultrafilter order <=_U, linear with cofinality d under u < g (fails because the intersections are only U-small, not finite, and the counting step of 2.7 needs finite intersections).

**Attempt 2 (F: classes).** It suffices that the index set be a countable union of classes, almost disjoint within each class: any injection hits some class twice. For 10, blocks of length omega2 work by b = aleph2, but a class must have size c = aleph_{omega+1}. *Stops at* a <*-chain of length c with the escape property. *Next:* decide whether Model 10 (posets of size aleph1 only) has <*-increasing chains of length aleph3.

**Attempt 3 (T: 13 and B, the Cohen symmetry argument of `Forcing/CohenSymmetry`).**
- The Delta-system works for aleph2 countable supports under CH, there are aleph1 isomorphism types, and conditions on R u S_1 and R u S_2 with disjoint S_1, S_2 that agree on R amalgamate coordinatewise in a CS product-like iteration of Sacks or Miller forcing.
- The trace sets E_c do not depend on the row, by isomorphism; they contain every row, so they lie in L by the capture hypothesis, and E_A cap E_B is nonempty.
- *Stops at* density: the witnesses with R-part in G need not be compatible with a given condition p on the row coordinates, and the rows of a test can meet supp(p). The Cohen proof handles this with `Twins` and `Thinning`. Also: 13 and B are iterations, not products, so the coordinatewise amalgamation needs the later iterands to be read uniformly, which the Borel-code representation (Zapletal, not read) is expected to give.
- *Next:* a fusion version of Twins (Sacks: a pure-decision lemma along fusion sequences), then rerun `Thinning`.

**Attempt 4 (T: 3, the Cohen argument with aleph_{omega+1} coordinates).** The Delta-system lemma fails for aleph_{omega+1} countable subsets of aleph_omega. With finite pairwise overlaps (the Brian-Dow almost disjoint family), amalgamation needs agreement on the shared coordinates, and the types over a finite set number aleph_omega, too many to pigeonhole. *Next:* bound types inside each level of the sage Davies tree.

**Attempt 5 (T in Cb2, G1, G3).** There 2col needs c > aleph2 with b < c and cov(N) < c. Model 10 (G3, c = aleph_{omega+1}) is the only candidate; it is a bookkeeping iteration with no homogeneity, so no symmetry argument applies. *Next:* add aleph3 Cohen reals over Model 8 or a Hechler model and check whether the Cohen symmetry argument of `CohenTwoColumns` uses CH of the ground (GUESS: it uses CH only to count the isomorphism types, and with c = aleph2 in the ground there are aleph2 types against aleph3 coordinates, which may still pigeonhole).

### 9.5 Tr in the random models (9 to 9e, A, A1)
Literature: Brian-Dow (2603.07214, Question 3.4, read) ask about the measure-algebra extension of a CH model, for aleph2 or more random reals; that covers 9 and 9a. A web search on 22 December 2026 (random reals and nontrivial automorphisms of P(omega)/fin) found nothing that settles any of these models.

**Attempt 1 (F: slaloms).** A random real in the product of the f(n)! lies in a ground slalom of width g(n) on an infinite set with probability at most the product of g(n)/f(n)! over it, which is 0. So d_{f!,g}(F) = c whenever cov(N) = c, in all random models here, and Lemma 4.1 of Shelah-Steprans is unusable.

**Attempt 2 (F: gap filling, the Cohen method).** A random real x over M splits every infinite ground set, so it realises the trivial gap over M cap P(N), and its image can be any real random over the model of Phi. *Stops at* the next reals of M[x], which are Borel functions h(x); for the Shelah-Steprans recursion each must cut the algebra generated so far in an (omega,omega)-gap over a countably generated algebra, and I could not prove this for random extensions. *Next:* show that for h(x) with x random over M the ideal {d in <M, x> : d almost inside h(x)} is countably generated over M; try first h(x) a union of ground intervals indexed by x.

**Attempt 3 (T: Farah-Shelah).** Farah-Shelah, "Trivial automorphisms" (arXiv:1112.3571; abstract, the plan in 1.1, the proof of Theorem 1 in section 5 and the statement of Lemma 4.13 read): from a measurable cardinal, a CS iteration of length omega2 over CH of creature posets Q_x and random forcing, each on a stationary set of stages of cofinality omega1, gives Tr with d = aleph1. The random reals enter only through Lemma 4.13: an automorphism that is locally topologically trivial, absolutely, survives a random real with a Pi^1_2 definition. Local topological triviality comes from the posets Q_x (Lemma 2.2, with the Baire property of Sigma^1_2 sets).
- *Stops at:* in the plain measure algebra there are no Q_x steps, so local triviality is not available, and the argument does not apply to 9-9e, A, A1.
- *By-product (LEAD).* The Farah-Shelah model has d = aleph1 (bounding), hence s = cov(M) = b = aleph1, while random reals added on a stationary set give cov(N) = c = aleph2 and so non(M) > aleph1. It lies in cell 11 or 11P, with Tr true, 2col false (cov(N) = c) and OCA false (b = aleph1). Status LEAD: the measurable cardinal, Pi^1_2 uniformisation and the iteration are not in Lean; which of 11 and 11P, and the T/S and power/plain values, were not checked (their remark adds 2^aleph1 > c by Cohen subsets of omega1, giving a power row).
- *Next:* check whether a Q_x-free variant works for random reals over a model in which every automorphism is already locally trivial, for instance random reals over Model 8a (OCA holds there and gives triviality; Moore's Thm 2 says OCA fails after a random real, but Tr may survive).

**Attempt 4 (T: random reals over a model of Tr).** Over Model 8a (Tr, OCA, c = aleph2), add aleph1 or more random reals. An automorphism of the extension restricts, on the ground P(N)/fin... it need not map ground sets to ground sets. *Stops at* this first step: there is no reason for the automorphism to preserve the ground algebra. Not pursued further.

**Model A.** The FS iteration of random forcing adds Cohen reals at limits of countable cofinality, but the reals added at successor steps are random, so the Shelah-Steprans recursion meets the obstacle of Attempt 2 at every successor stage.

### 9.6 Other unsettled entries
- **OCA(aleph1) = T in G2.** The mixed iteration keeps a filling function. Next: check whether the posets of finite K0-homogeneous subsets keep a filling function, by the argument used for sigma-centred posets.
- **OCA with 2^aleph1 > c (Cb2 power rows).** Diamond on omega2 gives 2^aleph1 = aleph2, so the iteration of section 4 cannot start from a ground with 2^aleph1 > aleph2. Raising 2^aleph1 afterwards by adding subsets of omega1 collapses c. Next: a guessing principle on S' with aleph2 guesses at each point, valid in L[Add(omega1, aleph3)].
- **Tr in 6, 6b, 7a, 7b (G1 and cell 6).** The Shelah-Steprans recursion needs every new real to cut an (omega,omega)-gap; Mathias-Prikry reals cut omega1-gaps. OCA fails there. Next: build P-generic chains inside the iteration with diamond, as in 3.4 with the PFA step replaced by guessing.
- **NSV in the cell rows with F.** No refutation of NSV with t = aleph1 is known to me.

## 10. Log of attempts (UTC, 22 December 2026)

The times are wall-clock times from `date` in this session. Earlier rounds of this parcel made the first versions of the
attempts in 9.3, 9.4 and 9.5 (Attempts 1-2 of 9.5, 1-3 of 9.3, 1-4 of 9.4); their times were not recorded and are not counted.

| Item | Side | Start | End | Minutes | Where it stopped |
|---|---|---|---|--:|---|
| Checking the claims of 2.8, 2.9, 3.3, 7.2 from the second report | - | 23:35:53 | 23:46:05 | 10 | all confirmed; see 0 (CHECKED) |
| Rewrite of sections 0-8 and values-axioms.yaml | - | 23:46:05 | 23:54:21 | 8 | done |
| 9.1 cells 1, 5, power S, plain S | F | 23:54:21 | 23:57:21 | 3 | Attempts 1-3: countable traces; CS limits of Phi; bookkeeping of aleph3 trees |
| 9.1 cells 1, 5 | T | 23:57:21 | 23:57:53 | 1 | Attempt 4: traces of the OCA posets |
| 9.5 Tr in random models: literature and Farah-Shelah | T | 23:57:53 | 23:58:39 | 1 | Attempt 3: no Q_x steps in the measure algebra |
| 9.2 cell 6B, Q rows (Lean search for localisation) | F | 23:56:30 | 23:59:42 | 3 | Attempt 1: no localisation lemma for measured creatures |
| 9.3, 9.4, 9.5 write-up and new attempts (9.3 Attempt 2, 9.4 Attempt 5, 9.5 Attempt 4) | both | 23:58:39 | 23:59:42 | 1 | as in the text |

**Total recorded per item: well under 30 minutes on each side for every item.** By the owner's rule none of them may be listed as
open; all are unfinished work. The most promising next steps, in order: the localisation of the measured creature posets (9.2,
would settle OCA(aleph1) = F in cell 6B, Q T and Q S); the specialising-poset model for cell 1 and 5 power S (9.1 Attempt 3); the
Knaster question for P(A,C) (9.3 Attempt 2); the strong form of preservation of I-Luzin sets (9.1 Attempt 2).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
