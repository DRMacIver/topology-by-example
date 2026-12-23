# Property B, third manuscript: t > aleph1, not-A with t > aleph1, the Laver models, 7b

A: every countably tight compact Hausdorff space is sequential. B: every completely normal (T5) compact Hausdorff space is sequentially compact.
J: every separable T5 compactum is countably tight. Labels as in the brief. "Compactum" means compact Hausdorff space. For b contained in a countable dense set, b' is the set of accumulation points of b.

## 0. Results
Errors first.
1. **SZ fails in 7b** (section 1), so the route "7b via SZ", proposed in `property-B-2.md` 7.1 and 7.4, is closed. Corrected there. More generally SZ implies K.
2. **7b has t = aleph1** (it is cell 1 with 2^aleph1 > c; b = s = aleph2). So neither the rule "C, J, KC => B" nor any argument with p > aleph1 applies to it. `property-B-2.md` puts 7b in its section 7 on t > aleph1, which is misleading.
3. Tall's survey states b = q = aleph2 for MA(S)[S]. This contradicts "no uncountable Q-set" there (LEAN: `exists_ctm_noSouslin_noQSet`; q = aleph1 is also what arXiv 1607.04368, section 4, uses). I treat the "= q" as a slip of that survey.

Results.
4. **Theorem 2.1 (PROVED HERE).** In a T5 compactum every relatively discrete sequence can be expanded to open sets with the same accumulation points. Hence **B holds iff every infinite T5 compactum has a nontrivial convergent sequence** (2.2).
5. **MA(aleph1) => SZ is now proved** (section 1), from Lemma 8.1 of `perfect-normality.md`.
6. **not-A is realised with t > aleph1**, in the row MA(aleph1) (PUBLISHED, read: Dow) and in the row "t > aleph1 with a Souslin tree" (from the same paper, 4.2). Both are variants, not library models.
7. After forcing with a Souslin tree a separable T5 compactum has no uncountable relatively discrete family of nonempty closed G_delta sets (3.1, PROVED HERE).
8. *Not settled:* B in 4, 6, 6b, 7a, 8, 8a, 10, 7b, 11, 11a, realised_all_large_noTree; A in 4, 6, 6b, 7a, 8, 8a, 10. **The 30 minutes on each side are not reached for any of them** (section 7).

## 1. SZ (PROVED HERE)
SZ: every countably tight compactum of countable spread is hereditarily Lindelof (HL).
* **SZ => K.** Let X be a hereditarily separable compactum. It is countably tight and has countable spread, so by SZ it is HL, hence perfectly normal. As K fails in 6b, 7a, 7b (`values-perfect-normality.yaml`, checked), 11, 11a, 9d, 9e, **SZ fails there**.
* **MA(aleph1) => SZ.** Let X be a countably tight compactum which is not HL. It has right-separated points x_a (a < omega1) with open U_a containing x_a and x_b not in U_a for b > a. The part "S-space" of Lemma 8.1 in `perfect-normality.md` shows that the poset P_X of finite free sets is ccc; it uses of X only compactness and countable tightness.
  An uncountable set of singletons are conditions, so some condition forces the generic free set to be uncountable; MA(aleph1) gives an uncountable free set, whose points form an uncountable discrete subspace. So the spread is uncountable. (The lemma quotes Malykhin's theorem that finite powers of a countably tight compactum are countably tight; published, not read.)

## 2. Convergent sequences in T5 compacta (PROVED HERE)
**Theorem 2.1.** Let K be a T5 compactum, A = {a_i : i < omega} an infinite relatively discrete subset (a_i distinct), L = cl A \ A. There are open V_i containing a_i such that the intersection over n of cl(union of V_i, i >= n) is contained in L.
*Proof.* A is open in cl A, so L is closed. Choose open W_0 = K, W_1, ... containing L with cl W_{n+1} contained in W_n \ {a_0,...,a_n}. Then Z = intersection of the W_n is closed, contains L and misses A. A and Z \ L are separated: cl A cap (Z \ L) = (A u L) cap (Z \ L) is empty, and cl(Z \ L) is contained in Z, which misses A.
Let V, G be disjoint open sets containing A and Z \ L. Let n(i) be the largest n with a_i in W_n. For each n only finitely many a_i are outside W_n, since the accumulation points of A lie in L; so n(i) -> infinity. Put V_i = V cap W_{n(i)}. A point y in the intersection is in every cl W_n, so in Z; it is in cl V, so not in G; hence y is in L. QED

This is close to an argument in Nyikos, Shapirovskii, Szentmiklossy and Velickovic, *Complete normality and countable compactness*, Topology Proc. 17 (1992), proof of Lemma 1 (read after I had the theorem).

**Corollary 2.2.** Let K be a T5 compactum and E dense in K.
(a) If a_i -> c is a nontrivial convergent sequence in K, there are open V_i containing a_i which converge to c, and so a sequence of points e_i of E cap V_i converging to c.
(b) If b is a sequence of distinct isolated points and A a countable relatively discrete subset of b', there is an infinite b_1 contained in b with b_1' contained in cl A \ A.
(c) A T5 compactification K of the discrete omega in which no sequence of omega converges has **no nontrivial convergent sequence at all**, also not in its remainder.
(d) **B holds iff every infinite T5 compactum contains a nontrivial convergent sequence.**
*Proof.* (a) Omit c from the sequence and take L = {c}. If y != c were an accumulation point of a selection from the V_i, y would be in L. (b) Choose distinct points of b in the V_i, which meet b infinitely often. (c) By (a) with E = omega; infinitely many e_i are distinct, as c is not isolated in cl{a_i} and c is in the remainder.
(d) If B fails, `property-B.md` 4.1 gives a K as in (c). Conversely an infinite sequentially compact space has a nontrivial convergent sequence. QED

So under J property B is exactly Arhangelskii's question whether every infinite countably tight T5 compactum has a nontrivial convergent sequence (Classic Problem V in Nyikos's list, arXiv math/0312456, pp. 78-81, read). *What that text says (2003):* PFA gives a positive answer; under MA + not CH it was not known whether the answer can be negative. I found nothing later on this; four searches.

**Corollary 2.3 (what a construction of a counterexample must do).** Let K be a T5 closed subspace of 2^kappa, g < kappa of uncountable cofinality, X the restriction of K to g, and a_i -> c a nontrivial convergent sequence in X. Then there are b < g and basic open V_i containing a_i, given by coordinates below b, such that for each coordinate x in [b,g) almost all V_i are contained in {q : q(x) = c(x)}.
*Proof.* X is T5, as a closed continuous image of K. Take basic V_i by 2.2(a); countably many finite sets of coordinates are bounded in g. QED
If c has character less than p and is in the closure of a countable set not containing it, such sequences a_i exist. So if g >= omega1 has cofinality omega1 and p > aleph1, a T5 inverse limit of length c must pass such a condition at *every* nonisolated point of X that is in the closure of a countable set.
In particular **a system in which each nonempty open set of X_b is split at all late coordinates (all LS spaces, and Cohen-generic splittings) is never T5 after p > aleph1 has been forced**, even if it was T5 before.

## 3. B when t > aleph1, or in MA(S)[S]
### 3.1 Lemma (PROVED HERE)
**Let S be a Souslin tree and g generic. In V[g] let K be a T5 compactum with a countable dense set E. There is no family {F_a : a < omega1} of nonempty closed G_delta sets with F_a disjoint from cl(union of F_b, b != a) for all a.**
*Proof.* We may take S to have at least two immediate successors at each node, and E = omega as a set. Choose open O_{a,n} containing F_a with cl O_{a,n+1} contained in O_{a,n} and intersection F_a; let w_{a,n} = O_{a,n} cap E. For A contained in omega1 the unions F_A and F_{A^c} are separated, so there is an open U containing F_A with cl U disjoint from F_{A^c}. Put b = U cap E.
By compactness a is in A iff some w_{a,n} is contained in b, and a is not in A iff some w_{a,n} is disjoint from b (w_{a,n} is not empty and cl w_{a,n} = cl O_{a,n}). So A is computed from b and the sequences w_a. S is ccc and adds no reals, so there is h(a) in [a, omega1) such that all nodes of level h(a) decide w_a.
Let A be the set of a such that g passes through the first immediate successor of its node of level h(a). The corresponding b is in V, and some s in g forces that b computes A. Take a >= the level of s and t >= s of level h(a) in S. Then t decides w_a, so with b it decides whether a is in A; but two successors of t decide this differently. Contradiction. QED

For first countable K this says that K has countable spread. Together with "MA(S)[S] has no first countable compact S-space" (`perfect-normality.md`, end of 9.1) a first countable separable T5 compactum is HL there.
### 3.2 Where the proof of B in `realised_all_large_noTree` stops
If in K every right-separated family of closed G_delta sets F_a, with neighbourhoods O_a missing the later F_b, had an uncountable subfamily as in 3.1, then every open set would be a countable union of compact sets, K would be HL and B would follow.
The poset of 9.1 works for such families if there is a sequence of the F_a all of whose accumulation points are outside W = union of the O_a. This is one statement and is decided by a node. If there is no such sequence for some uncountable subfamily, then a separable piece of W is countably compact, locally compact, T5 and not compact, and its one-point compactification is a countably tight T5 compactum in which no sequence converges to the point at infinity.
So the *missing lemma* is A for T5 compacta, in the form "a separable, locally compact, countably compact T5 space is compact". Its known proofs use PFA(S)[S] (or posets of size aleph2 with the aleph2-p.i.c.), not MA for ccc posets.
* PUBLISHED (statements read, proofs not): Tall, arXiv 1607.04368, section 4: PFA(S)[S] implies A and that every countably compact T5 space is sequentially compact; so A and B. Tall, arXiv 1607.04370, Theorem 4.1 with items M-M and 10.6: the same in one model of MA(S)[S] without large cardinals. That text says itself that some proofs are not available in print and that one had a gap.
  LEAD: so B and A should hold in some model of cell 1, plain S. This does not decide them in the library model, which is an iteration of ccc posets only. No value recorded.
### 3.3 B from OCA and MA (8, 8a)
By J and 2.2 a counterexample is countably tight, without convergent sequences, with all points of the remainder of character c. *Attempt A:* repeat 2.2(b): there are b_x (x < omega1), almost decreasing, with b_x' decreasing, as t > aleph1. One wants points y_x in b_x' \ b_{x+1}' with b_x' disjoint from cl{y_z : z < x}; then (y_x) is an uncountable free sequence, against countable tightness.
At a single limit stage this can be arranged (choose the y_z in a clopen set missing part of b_x'). *Obstruction:* the choice must work at all limits below omega1 at once. This is the point at which the proofs from PFA use a proper poset which is not ccc; MA(aleph1) with aleph1 dense sets does not reach it, and by 4.1 it cannot be done without T5.
*Attempt B:* apply OCA to the traces on omega of neighbourhoods of the points of an uncountable discrete set D (it exists by section 1). A colouring needs a real for each point of D from which membership in cl(b) can be read, for all b contained in omega. A neighbourhood base of a point has size c here, and 3.1 shows that closed G_delta sets in place of points would do; but the family of closed G_delta sets need not be relatively discrete. Not carried further.

## 4. Not A with t > aleph1
**4.1 MA(aleph1) + c = aleph2 + not A.** PUBLISHED (read): A. Dow, *Generalized side-conditions and Moore-Mrowka*, Theorem 0.1 and Corollary 6.4; the ground model needs only 2^omega < 2^{omega1} = omega2, no large cardinal. With 12 (where A holds) **A takes both values under MA(aleph1)**. Row: t = c = aleph2 = 2^aleph1, MA(aleph1).
**4.2 t > aleph1 with a Souslin tree + not A** (from the lemmas of that paper; PROVED HERE relative to them). Let P_T be Dow's poset for T = 2^{<omega2} of the ground model (or as in his Theorem 6.3). Over V^{P_T} iterate with finite supports, length omega2: first a Cohen real, which adds a Souslin tree, then all sigma-centred posets of size aleph1, by bookkeeping.
* Dow's proof of 6.3 uses of the iteration only that the iterands are ccc, Souslin-free and of size at most aleph1 (his 5.5(2), 6.2; the proof is given for "a finite-support iteration of Souslin-free ccc posets of cardinality omega1"). A sigma-centred poset is Souslin-free: a Souslin tree embedded in it would be a countable union of pairwise compatible sets, that is of chains.
* So X(T) is still first countable and initially omega1-compact, and not compact. By his 7.1 its compactifications are countably tight; X(T) is countably compact, so sequentially closed, and dense. So A fails.
* c = 2^aleph1 = aleph2, and MA(sigma-centred) holds for aleph1 dense sets (a sigma-centred poset has, for aleph1 dense sets, a sigma-centred subposet of size aleph1 which suffices), so p = t = aleph2. The Souslin tree of the Cohen real is kept by sigma-centred posets.
**4.3** These spaces say nothing about B: X(T) is first countable, and every infinite closed subset of its compactification meets X(T) (Dow 5.5(5)), so it contains convergent sequences. For the same reason they do not refute KC.
**4.4** For the library models themselves (4, 6, 6b, 7a, 8, 8a, 10) nothing follows: they are built over other ground models, not over V^{P_T}.

## 5. Not B when t > aleph1: a construction of length omega2
*Plan.* X_x contained in 2^x, x < omega2, built along a finite-support iteration of sigma-centred posets (as for 7a), X_x in V_x; diamond on cofinality omega of omega2 holds (Shelah, from 2^aleph1 = aleph2, or from L) and guesses points p of X_x. At stage x split S = {q : q = p on E}, E countable, by giving the clopen annuli {q : first difference from p on E at the n-th place} Cohen colours.
*What works (sketch).* If the earlier stages at which p was split are cofinal in x and E contains cofinally many of them, then each set D in V_e, e < x, which accumulates at a point of S accumulates at both halves: near p there are members of D on the other side at late splitting coordinates, and Cohen colours do the rest. No thinness of S is needed. This would give a compactum of weight c = p = aleph2 without convergent sequences.
*Where it stops.* (i) The first time that p is split after a stage e, S contains uncountably many points of V_e (S is a closed G_delta and p|e has character aleph1). Only countably many of the captured sets of V_e can be separated from p by a countable E, so some captured set loses points at that stage. Hence hereditary separability is not proved.
(ii) **By 2.3 the space so obtained is not T5**, since Cohen colours split every open set of an earlier stage. So late splittings must be constant on suitable open sets V_i converging to each given limit c: for a countable set {a_i} in X_b and almost all late x, S_x must miss the fibres of almost all a_i.
*Counting.* For each stage b the set S_x may meet the fibres of only finitely many points of a given countable subset of X_b; if this holds for all countable subsets in V_b, then (ccc) S_x meets the fibres of only finitely many points of X_b in V_b. Since p|b has character aleph1 in X_b, this again needs separation of p from uncountably many points at one stage, by coordinates below x at which p was split and they were not.
*Next.* A splitting S_x which is not a G_delta (a closed set defined by a sigma-centred poset such as eventually different reals), or a tree of clopen annuli of type omega1 at p, so that 2.3 is built in. Hereditary separability is not needed: 2.2 and J ask only for countable tightness and T5.
*Dow's spaces (4.1) as a pattern.* They have first countable points, which 2.2 forbids. One would need his T-algebras with all branches of cofinality omega1 or more; but new branches of cofinality omega appear with each new real, and they are first countable by his 6.2. So the pattern fails at this point and not at complete normality.

## 6. Laver models, and 7b
### 6.1 Laver, not B
The test case of `property-B-2.md` section 6 is less harmful than stated there. **Observation (PROVED HERE).** Let T be a Laver tree of V_a and K a compactification of omega in V_a with a clopen set u which splits the successor set of s for every s in T above the stem. Then some T' <= T forces that the range of the Laver real is split by u, so does not converge in K.
*Proof.* Keep at s the successors in u if |s| is even and those outside u if |s| is odd. QED
So single conditions can make the range one-coloured at a given stage, but to have no convergent sequence it is enough that countably many infinite sets are split by one clopen set. That aleph1 ground model sets can do this for countably many sets of the extension is the statement s^omega = aleph1 (`perfect-normality.md`, section 5). *Where it stops:* 2.1 again. Complete normality needs capture of closures, and the lost halves (q_s, other colour) are still there. I did not find a T5 space.
### 6.2 Laver, B
If K is a counterexample of weight aleph1, 2.2(c) says that no sequence of K converges, in every later model as well. By 2.1 the closure of the successor points could be used for an unseparated pair, but K has no convergent ground model sequence, so the successor sets have large limit sets and the pair is not found. LS in its additive form fails for the obvious reals (interval parities of the Laver reals l_a): below any condition a later Laver real can be made almost homogeneous for given earlier parities. HEURISTIC.
### 6.3 7b
SPR and J hold (2^aleph1 > c), SZ fails (section 1), LS and FG fail (s = aleph2). A counterexample has countable spread, is not HL, and by 2.2 has no convergent sequence; its weight is at least s = c = aleph2. So it is a compactum of countable spread and weight aleph2 of the kind attempted in section 5, but with t = aleph1, so 2.3 does not apply at points of character aleph1. For not B in 7b the construction of section 5 is therefore *less* restricted than under t > aleph1; only the obstacle (i) is known. For B one would need that a T5 compactum of countable spread has a point of countable character or a convergent sequence. Not settled.

## 7. Log (UTC, Wed 23 Dec 2026)
| Start | End | Question, side | Where it stopped |
|---|---|---|---|
| 00:20 | 00:27 | literature for (1b), (2); first ideas on not A and not B with t > aleph1 | Dow's theorem; the obstacle in section 5 |
| 00:27 | 00:28 | repairs of the referee worked into property-B-2.md and values-B.yaml | done |
| 00:28 | 00:37 | one long run through (1a) not B, (1b) B, (2), then (3) and (4), both sides | theorem 2.1, lemma 3.1, 4.2; stops as in 3.2, 3.3, 5, 6 |
| 00:37 | 00:40 | writing | |

The clock was not read between the questions within the third entry, so no split by question can be given; most of it went to section 5. **Total mathematical time about 16 minutes for all questions together.** So no question here has 30 minutes on either side, and none can be listed as open on this basis.

## 8. Values
Rules: SZ => K; Co => SZ. Variants: `dow-ma-not-A` (4.1), `dow-sigma-centred-tree-not-A` (4.2). No value of B is new.

## 9. What needs checking
2.1-2.3, 3.1, section 1, and 4.2 (that the lemmas of Dow's paper are used within their hypotheses).

## 10. Literature read in this session
Nyikos, Classic Problems V and VI with the comments of 2003 (arXiv math/0312456); Nyikos, Shapirovskii, Szentmiklossy, Velickovic (1992); Tall, arXiv 1607.04368 (section 4) and 1607.04370 (sections 2-4); Tall, arXiv 1104.3471 (sections 5-6 in part); Dow, *Generalized side-conditions and Moore-Mrowka* (introduction, 5.5, section 6, 7.1); Dow and Juhasz, arXiv 2012.02751, section 2.
Not obtained: Larson-Todorcevic, *Katetov's problem*; Nyikos, *Hereditary normality versus countable tightness in countably compact spaces* (1992).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
