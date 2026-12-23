# Axioms, part 11: Tr true in cell 4 and in the Q rows

Parcel `axioms`. Read with `axioms-8.md` (Theorem T'), `axioms-9.md` 3-4, `axioms-check-8.md` 3 (Report 8), `axioms-check-10.md`,
`axioms-check-16.md`. Labels as in BRIEF.md. Second reader: axioms-check-22.md ("Report 22"). **Its repairs were written into this file by that reader** and are marked [Report 22]: clause (R1*) in place of (R1), a new proof of Lemma 2.3, the rounding and the names in 2.6 (ii). The old clause and proof are kept in 2.3a.

## 0. Log

* 03:42:53 start of the round (reading); 03:43:23 Question 1 (library `FiniteNorm`).

## 1. Question 1: Tr in cell 4, power and plain

### 1.1 (E) for `fkPoset` (PROVED HERE; no amalgamation is needed)

Let M < H(theta) be countable, (A, z) a pair which escapes M, e' in M a name of a partial function from omega to 2, k < omega, and C in M a
condition with stem o.

**Claim.** There are j in A, j >= k, and C' in M, C' <= C with the *same stem* o, such that C' refutes z at j.
*Proof.* For each j the name "e'(j), or 'undefined'" has three possible values. By LEAN `FiniteNorm.exists_decision` (Model.lean: a name with finitely
many possible values is decided by an extension with the same stem) there is C_j <= C with stem o which decides it, say as v_j. Choose the sequence (C_j, v_j)
in M. Let e(j) = v_j when v_j is not 'undefined'. So e is a partial function in M. As (A, z) escapes M, there is j in A, j >= k, with not
e(j) = z(j). Then C_j is in M and forces that e'(j) is undefined or different from z(j). QED

The step which seemed to need amalgamation came from deciding "some j >= k is refuted" with different j above different nodes. Deciding e'(j) for one j at a time
gives one j and one condition of M.

*Fusion.* The generic condition of LEAN `fkPoset_isProper` is the limit of a fusion all of whose stages are in M, where the parts of stage i + 1 at its finitely
many nodes below w(i + 1) lie in a prescribed open set D(i, t). The sets need only satisfy: every C in M with stem t has an extension in M with stem t in D(i, t)
(`exists_decided_fusion`, with K = the conditions of M; D need not belong to M). Add to D(i, t) the demand "C refutes z for the n-th pair (name, k) of M, for all n <= i".
By the Claim, used i + 1 times, this is met. An extension r of the limit has a node beyond w(n + 1), and its part there is below a part of stage n + 1. So the limit forces that (A, z)
escapes M[G]. Hence `fkPoset` has (E). QED

### 1.2 Proposition N' (PROVED HERE)

P(j) = 2^(k_j) as in the library. X_j is a set with P(j)^2 elements. *Weights:* a sequence nu = (nu_j) of functions nu_j >= 0 on X_j of total mass at most some
constant. A point t of prod X_j *escapes* M if for all nu in M and all rational e < 1 the sum S_e(nu, t) = sum_j P(j)^e nu_j(t(j)) is finite.

(0) *Existence.* For M countable list the weights (mass <= 1) of M as nu^0, nu^1, ... At most P(j) 2^j (j + 1) points u have nu^n_j(u) >= 2^-j / P(j) for some n <= j.
This is less than P(j)^2 for large j; choose t(j) outside. Then t escapes M.

*Rounding.* A name of a weight may be rounded up to values in (1/P(j)^2) Z; this adds at most sum P(j)^(e-2) to the sum and at most 1 to the mass. So names have finitely many possible
values, and their number is at most a fixed iterated exponential of k_j. An *interpretation* of names nu^0, ..., nu^c by a decreasing sequence (r_l) in M
is a sequence nu*^i in M such that r_l decides nu^i restricted to l as nu*^i restricted to l.

**(N'1) One step.** Let Q be proper and either (L) every name in M of a function bounded as above is captured below some extension of each condition by a slalom of width at most P(j)^eta, for
each rational eta > 0; or (B) random forcing. Let Q be in M, t escape M, and let (r_l), nu*^i be an interpretation as above, e_i < 1 and eps > 0. Then there is an M-generic q <= r_0 which forces that t escapes
M[G] and that S_(e_i)(nu^i, t) <= S_(e_i)(nu*^i, t) + eps for all i <= c.
*Proof.* One may treat one name nu and one e, the finitely many together.
(L) Let e + 2 eta < 1. In M choose for each l a condition C_l <= r_l and a slalom T_l of width at most P^eta which captures nu below C_l; decide the first values, so that T_l(j) = {nu*_j} for j < l.
Let a^l_j be the mean of the members of T_l(j), and b_j = (1/(j+1)) sum_(l <= j) a^l_j. Then b is a weight in M, and C_l forces, for j >= l,
nu_j <= P(j)^eta a^l_j <= P(j)^eta (j + 1) b_j. As (j + 1) <= P(j)^eta for large j, the tail of S_e(nu, t) from l on is at most the tail of S_(e+2eta)(b, t), for l large. That tends to 0.
Take l with tail < eps and any M-generic q <= C_l. The other names of M: the conditions which capture a given name in a slalom of width P^eta of M form a dense set in M. So q meets it,
and nu_j <= P^eta (mean) for a mean in M, so S_e(nu, t) is finite.
(B) Let a^l_j be the mean of nu_j over the positive set r_l, and b as before. The mean over r_l of the tail of S_e(nu, t) from l on is at most sum_(j >= l) P^e (j+1) b_j(t(j)), which
tends to 0. Take l with this below eps^2/2. The set q of points of r_l where the tail is at most eps is positive. Random forcing is ccc, so q is M-generic. For each other name the mean of
S_e over all points is finite, so S_e is finite almost everywhere. QED
The averaging b is what replaces "the decreasing conditions decide the finitely many exceptional places": it makes the choice of l uniform.

**(N'2) Iterations.** Let P_gamma be a countable-support iteration of such posets. By induction on gamma: if beta < gamma are in M, q in P_beta is M-generic and forces that t escapes M[G_beta], and if in M[G_beta] there are
(r_l) in the quotient and nu*^i which interpret nu^i, i <= c, then some q+ in P_gamma with q+|beta = q is M-generic, below r_0, and forces that t escapes M[G_gamma] and S_(e_i)(nu^i, t) <= S_(e_i)(nu*^i, t) + eps.
*Successor gamma = d + 1.* In M[G_d] let L <= omega be the largest number such that r_l|d is in G_d for all l < L, and continue (r_l(d))_(l < L) by a decreasing sequence deciding more and more. It interprets nu^i as some nu'^i in M[G_d], and r_l|d
forces nu'^i|l = nu*^i|l (the r_l decrease). So (r_l|d) interprets nu'^i as nu*^i. Use the induction hypothesis with eps/2, and then (N'1) with eps/2.
*Limit.* Let gamma_n be cofinal in sup(M cap gamma), gamma_0 = beta. List the dense sets D_n and the pairs (nu^n, e_n) in M, beginning with the given ones. At step n we have in M[G_(gamma_n)] a condition p_n of the quotient with p_n|gamma_n in G_(gamma_n), and
sequences r^n_l <= p_n interpreting nu^i (i < c + n) as nu^(i,n). In M[G_(gamma_n)] choose for each l a condition p^l <= r^n_l in D_n and a decreasing sequence below p^l which interprets the nu^i, i <= c + n, as nu^(i,(l)). It agrees with nu^(i,n) below l. As in (N'1) the
means b of the nu^((l)) show that for large l the tails from l on add at most eps 2^(-n-3), for all old i. Take such l >= n, p_(n+1) = p^l and this sequence. Use the induction hypothesis from gamma_n to gamma_(n+1), for the names of the new interpretations, with error eps 2^(-n-3).
The union q+ forces all p_n into G. Each partial sum of S_(e_i)(nu^i, t) is a partial sum of S_(e_i)(nu^(i,n), t) for some n, so it is at most the value at the entry of i plus eps. QED

**(N'3)** If V satisfies CH and P is an iteration of length omega2 as in Theorem T' whose iterands satisfy (L) or (B), then cov(M) = aleph1. *Proof.* Let g be a name of a member of prod X_j and p a condition. Take M containing both, t in V escaping M, and q as in (N'2). q forces that t
escapes M[G]. The point masses of g form a weight. So g(j) = t(j) only finitely often. Hence the sets {g : g(j) differs from t(j) for almost all j}, t in V, are aleph1 meagre sets which cover prod X_j. QED

*Who satisfies (L).* `fkPoset`: LEAN `fkPoset_localizes` (all widths c with P(j) <= c(j)^e for some e, all bounds which are iterated exponentials of k_j) and `exists_slim`. Silver forcing: the Laver property (LEAN `supplies_silver_hasLaverProperty`). R adds no reals.

### 1.3 The rows

Ground model L[Add(omega1, omega3)]. Countable-support iteration of length omega2: Silver forcing on E1, random forcing on E2 (disjoint stationary sets of ordinals of cofinality omega1), `fkPoset` cofinally often elsewhere, and R = `treePoset` cofinally often for the S row.

* Tr: Theorem T'. (E): Silver and random, Lemma 2 of Report 8; R (i); `fkPoset` 1.1. The aleph2-chain condition: LEAN `fkPoset_isPicIn`, the others as in axioms-8.
* s > aleph1: unsplit reals (LEAN `FiniteNorm/Real.lean`). So d and non(M) are > aleph1 (s <= d, s <= non(M)).
* b = aleph1: `fkPoset` is almost bounding (LEAN `fkPoset_almostBounding`), the others are bounding and so almost bounding (`AlternateBounding.lean`), and iterations keep the ground reals unbounded (`Unbounded.lean`).
* cov(M) = aleph1: (N'3). t = aleph1, not MA. ~Z: b = aleph1 gives an uncountable set concentrated on a countable set. ~Pa: d is at most the least size of a partition of the irrationals into compact sets.
* X, E: c = aleph2 < 2^aleph1 = aleph3. T row: LEAN `fkPoset_souslin`; Silver, random and iterations as in axioms-8. S row: R.
* Plain rows: Proposition C of Report 8 and axioms-check-16 3.3.

So **Tr holds in cell 4 power T, power S, plain T, plain S** (PROVED HERE, relative to Theorem T').

* 03:51:10 Question 1 written (sections 1.1-1.3). 03:51:10 Question 2 begun.

## 2. Question 2: the Q rows

### 2.0 Which property of random forcing does Theorem T' use?

Step 2 uses only this: below one of countably many stems s, both values of x(n) stay possible at **all** late n (so that x(l) = x(j) cannot be forced for l, j different and late), in the strong form that a relation which holds "almost surely below s"
determines a function on a cofinite set. Silver reals and creature reals give this only at infinitely many places. So I kept random forcing and changed the invariant instead. Lemma R of axioms-9 kills `Avoiding` ("each slalom is avoided by all but countably many x_l").
It does not kill the weaker statement which is needed: *for each countable M (with height delta) some M-generic condition makes all x_l, l >= delta, avoid all slaloms of M[G]*. This is preserved, by the averaging argument of 1.2 applied to a **set** K_j in place of the point t(j).

### 2.1 Numbers, and a tower of slaloms

P(j) = 2^(k_j), C(j), patt(j), labels(j), nodes(j) as in LEAN `CreatureQSet.Num`, `MeasuredQSet/Numbers`. Let L_j be the largest number with L_j^(j+2) <= k_j / 4 and w(j) = 2^(L_j). By `main_step` there, (j+1) nodes(j) <= w(j), so labels(j) and the number of nodes of length j + 1 are at most w(j).
And k_j / L_j tends to infinity, C(j) and m_j are far below L_j.

For sequences K = (K_j), K_j inside P(j), say that **K escapes M** if sum_j w(j)^c nu_j(K_j) is finite for all c and all weights nu = (nu_j) in M on the sets P(j) (nu_j >= 0, bounded total mass). Then every slalom S in M with |S(j)| <= w(j)^c satisfies: S(j) and K_j are disjoint for almost all j.
(Use nu_j = the uniform measure on S(j).)

**Lemma 2.1 (CH; PROVED HERE).** There are K^delta and x_delta in prod_j K^delta_j (delta < omega1) such that K^delta' is inside K^delta at almost all places for delta < delta', |K^delta_j| >= P(j)^(1/2) for almost all j, the x_delta are eventually different, and each countable M < H(theta) which contains the
sequence and a fixed enumeration of the reals satisfies: K^delta escapes M, for delta = M cap omega1.
*Proof.* Choose g_delta (delta < omega1) in omega^omega, all tending to infinity, with g_0(j) <= k_j / (2 L_j) and g_delta - g_delta' tending to infinity for delta < delta'. This is the usual recursion, and one can also keep room for functions between g_delta and its predecessors. Demand |K^delta_j| >= P(j)^(1/2) w(j)^(g_delta(j)) for almost all j.
At delta take a pseudo-intersection L of the earlier K's (use K^(delta_n) on the n-th of a sequence of long blocks, delta_n cofinal in delta) with |L_j| >= P(j)^(1/2) w(j)^(h(j)), h - g_delta tending to infinity. Let nu^0, nu^1, ... be the weights of mass <= 1 among the first delta reals. For a random subset of L_j of relative size about
w^(-(h-g_delta)(j)) the mean of nu^n_j(K_j) is at most this number. So some choice of K_j, of size at least P(j)^(1/2) w(j)^(g_delta(j)), has nu^n_j(K_j) <= 2^(n+2) w(j)^(-(h-g_delta)(j)) for all n <= j. As w(j) >= 2^j the sums converge. Choose x_delta in prod K^delta_j
eventually different from the earlier ones. The reals of M are the first delta ones. QED
So x_l lies in K^delta at almost all places for all l >= delta.

### 2.2 Good submodels

From now on V satisfies GCH, and x, K are as in 2.1. In an extension W of V with the same omega1, a countable M < H(theta)^W with x, K in M is **good** if K^delta escapes M, delta = M cap omega1. In V all these M are good.

A poset Q (in W) **keeps good models** if for each good M with Q in M, each interpretation (r_l), nu*^i of names of weights as in (N'1) and eps > 0 there is an M-generic q <= r_0 which forces that M[G] is good and that the sum for nu^i at K^delta is at most that for nu*^i plus eps.

**Lemma 2.2 (PROVED HERE).** (a) Random forcing keeps good models, and so does every proper Q with the property (L_w): bounded names (with a bound in M) are captured, densely often, by slaloms of width w(j)^eta, for each eta > 0. In case (L_w) *every* M-generic q below the chosen C_l serves; in case (B) almost every point.
(b) Countable-support iterations of posets which keep good models keep good models, in the form of (N'2), for every M in V as in 2.1. In particular they are proper, omega1 is preserved, and in V[G_xi] each set belongs to a good M.
*Proof.* (N'1) and (N'2) word for word: they use only that nu -> nu_j(t(j)) is additive and monotone, and that a factor (j+1) is absorbed by the weights. Here nu_j(K_j) has these properties, and (j+1) w(j)^c <= w(j)^(c+1). The generated condition q does not change delta. For the last statement: given a name and p in V, take M in V containing both. QED

*Remark on properness.* The iterands defined below are shown to have generic conditions over good M only. All iteration arguments start with a countable M in V and pass to M[G_beta], which is good. So this is enough for: properness of P_gamma, the aleph2-chain condition (CH at the stages, iterands of size aleph1; as in Shelah's theorem, whose proof uses hereditarily countable names below generic conditions
over models from V), (E), Souslin trees, and unboundedness of the ground reals. In the proof of Theorem T' the models M are only required to contain finitely many given sets, so they can be taken good. In its Step 1 the generic f1 may be any M-generic Silver condition, and by (a) M[x] is then good for a suitable one, stronger conditions included; in Step 2 M[x] is good for almost every x.
So **Theorem T' holds for iterations of posets which keep good models and satisfy (E) for good models, jointly** (one q for both). For (L_w) posets and random forcing "jointly" is automatic by (a): there every M-generic condition, or almost every real, keeps M good.

### 2.3 Two-sided codings do not have (E); a one-sided coding poset

*Correction of my first version of this section (written 03:58, withdrawn 04:03 after `date` 04:02:53):* I had used posets whose generic set D almost contains the graph of x_l for l in Y and is almost disjoint from it otherwise. These do **not** have (E).
Let l in Y, l' not in Y, both outside M, and suppose no real of M separates the two graphs. Then A = graph x_l cup graph x_l', z = graph x_l is a pair which escapes M, while D captures it below *every* condition.
The same difficulty for the two-sided posets C_Y of `BoundedQSet` was found independently, and repaired, in axioms-check-17.md: with a *branching* tower M separates the rows, (E) holds, and the four entries of axioms-9 for cells 11 and 11P stand. Here I change the coding instead of the family.

**The one-sided poset Q(T, Y).** T is an infinite subset of omega, Y a subset of omega1. Conditions are trees as in LEAN `CreatureQSet`, with the *measured* creatures of `MeasuredQSet.Creature` at the levels in T, the norms tending to infinity, and one label at each node at the levels outside T. One change: at the i-th level j of T the place parameter of the creature (size of the controlled patterns, largest norm)
is i instead of j, while P(j), C(j), labels(j) stay. As i <= j, all estimates (`Fit`, `Uniform`) hold a fortiori. Write u_d for the set of the label d. Clauses:
(R0) for l not in Y: at almost all levels j in T, at every node some label d has x_l(j) not in u_d;
(R1*) [Report 22] for l in Y: every branch of the tree has infinitely many nodes s, |s| = j in T, at which x_l is *possible*, that is, x_l(j) is in u_d for some label d of s.
By Koenig's lemma (R1*) says: for each m there is m' > m such that each branch has a node of length in [m, m') at which x_l is possible. The full tree satisfies (R1*); it passes to the part of a tree above a node, and it is kept when conditions below the parts above finitely many nodes of one length are glued (LEAN `Decide.lean`, `exists_glue`).
The generic branch gives D = {(j, p) : j in T, p in u_(d(j))}. By density (Lemma 2.3) D meets the graph of x_l in an infinite set iff l is in Y. So, if all Y are treated, each subset of the set of these graphs is a relative G_delta, and there is an uncountable Q-set. (As in LEAN `RandomGuess/CodeQSet.lean`.)

*Facts about creatures used.* (F1) One unit pays for colouring with C(j) colours, two for prescribing few points (LEAN `System`). A subset obtained by finitely many such operations has at least the part w(j)^(-1/2) of the labels, for large j. (F2) If D has norm n + 1 at the i-th level then D contains some D1 of norm n in which each pattern on at most i points outside the fixed points has at least **3/4** of the expected share. *Proof.* As `Uniform.exists_evenlyRich`, with 3/4 for 1/2: if a pattern on b <= i points has less than 3/4 of its share, some
other pattern on the same points has more than (1 + 2^(-i-2)) times its share, and near-uniformity costs a factor 1 + 2^(-i-4), so the density still increases by the factor 1 + 2^(-i-3) used there. (F3) If D1 is as in (F2) and D' is a subset of D1 with |D1 minus D'| <= 2^(-i-3)|D1|, then D' has norm n - 1 (n >= 1) **and the same fixed points as D1**. *Proof.* Each pattern keeps at least 3/4 - 1/8 of its share, so D' is evenly rich outside the fixed points of D1;
then its fixed points are among these (`EvenlyRich.fixed_subset`); the density changes by a factor at most 2.

**Lemma 2.3 (thinning without `Avoiding`; [Report 22], given the library's local arguments).** In W let p be a condition and a a finite set of indices, and let every creature of norm n + 1 inside the label sets of p at a node contain one of norm n with a property H (given blockwise as in `Homogeneous`: for a block [beta, beta') of levels H may depend on beta').
Then p has an extension with the same nodes up to a given late level all of whose later label sets have H, and whose labels omit x_l(j) for l in a minus Y.
*Proof.* Let M be good, containing p, a, H, let delta = M cap omega1 = {l_0, l_1, ...}. For each n choose in M a level m_n, a function beta -> beta' and, for each block [beta, beta') with beta >= m_n, label sets at the nodes of p in this block, in two steps.
(1) At *every* node s of length j in T and for each l in a cup {l_0, ..., l_n}: if l is not in Y, omit x_l(j); if l is in Y and x_l is possible at s, prescribe that x_l(j) is in u_d. For late j these points are pairwise different, twice their number is at most the place parameter, and no sign contradicts a fixed point, by (R0) and by the definition of "possible". This costs one unit (LEAN `Creature.thin`). (2) Pass to sets with H.
Let F_n(j) be the set of the points fixed at level j by these sets, for *all* blocks [beta, beta') with beta <= j < beta'. F_n is in M and has width at most (j+1) nodes(j) j C(j) <= w(j)^2. As M is good, F_n(j) and K^delta_j are disjoint for j >= j_n.
Outside M divide a final segment of omega into finite runs of blocks such that the n-th run begins after m_n and j_n, and use the n-th choice on the n-th run. The norms still tend to infinity (`exists_uniform` in LEAN `Thin.lean`: one thinner set serves for the greatest exponent). Let p' be the tree obtained.
(R0): for l = l_e < delta not in Y, x_l is omitted at all nodes from the e-th run on; for l >= delta, x_l(j) is in K^delta_j for almost all j, hence not fixed. (R1*): a branch of p' is a branch of p, so it has infinitely many nodes at which x_l is possible in p. For l = l_e < delta in Y it is still possible in p' at those from the e-th run on, by (1); for l >= delta it is possible at almost all levels in T, being not fixed. QED
By elementarity such extensions exist in M when p, a, H are in M. With Lemma 2.3 the library arguments (`Decide`, `Homogeneous`, `Localize`) give in W: (S1) for a condition p, a late level m and a dense set there is an extension with the same nodes up to m and a level all of whose nodes give conditions in the dense set; (S2) names whose values with index attached to levels below j number at most C(j), for all late j in T, are read by one extension with the same nodes up to m: the values attached to j' are decided by the nodes of length j, the first member of T beyond j'.

*2.3a. The withdrawn version [Report 22].* The clause was: "(R1) for l in Y: above every node there is a node of some length j in T with a label d such that x_l(j) is in u_d." And the lemma read:
> **Lemma 2.3 (thinning without `Avoiding`; PROVED HERE, given the library's local arguments).** In W let p be a condition and a a finite set of indices, and let every creature of norm n + 1 inside the label sets of p at a node contain one of norm n with a property H (given blockwise as in `Homogeneous`). Then p has an extension with the same nodes up to a given late level all of whose later label sets have H, and whose labels omit x_l(j) for l in a minus Y.
> *Proof.* This is LEAN `exists_thin`, whose proof uses `Valid` through the mixing (`exists_mixture`). Replace that by: take a good M containing p, a and the choice functions, delta = M cap omega1, and enumerate delta as l_0, l_1, ... For each n there is in M a sequence of label sets with H at all late nodes of p, omitting x_l(j) for l in a and l among l_0, ..., l_n outside Y. The slalom F_n of the points fixed by these sets is in M and has width at most nodes(j) j C(j) <= w(j)^2.
> So F_n(j) and K^delta_j are disjoint for j >= j_n. Use the n-th sequence on the n-th block of levels, the blocks starting late enough, and in each block, above each node, one level at which x_(l_e)(j) is kept possible, for each e <= n with l_e in Y (by (R1) for p; prescribe it before thinning). (R0), (R1) hold for l < delta by construction, and for l >= delta since x_l(j) lies in K^delta_j for almost all j and so is not fixed. QED

It is false: thin the full tree, at each node not reached by the first label of its predecessor, so that x_l is not possible there. This satisfies (R1). With H = "omits the first label of the node" every extension as in the lemma violates (R1). The node given by (R1) may be cut off by the thinning below it.

**Proposition 2.4 (PROVED HERE).** (a) Q(T, Y) keeps good models, and is bounding for good M. (b) If M is good and (A, z) escapes M, then below each p in Q cap M there is an M-generic q which forces that M[G] is good and that (A, z) escapes M[G]. (c) It keeps Souslin trees.
*Proof.* Let delta = M cap omega1 and K = K^delta. The fusion consists of conditions C_0 >= C_1 >= ... in M and levels n_0 < n_1 < ... in T; C_(i+1) has the same nodes as C_i up to n_(i+1), and is chosen from a sequence (C_i^(n))_n of candidates *which is in M*, one candidate for each n in T (same nodes as C_i up to n). q has at the levels in [n_i, n_(i+1)) label sets D'(s) contained in the label set D(s) of C_i.
*Candidates.* C_i^(n) meets the next dense set of M (S1), has label sets as in (F2) beyond n, norms at least 2i + 20, omits x_(l)(j) beyond n for the first i members l of delta minus Y, and reads by (S2) the first i names of weights in M and the first i names of partial functions (three values for each argument).
*Late n: fixed points.* Let F(j) be the union over n <= j of the points fixed at level j by C_i^(n). F is in M and |F(j)| <= (j+1) w(j)^2. So F(j) and K_j are disjoint for j >= j_0. For n >= j_0 the candidate fixes no point of K_j beyond n.
*Late n: weights.* A rounded weight on P(j) has at most an iterated exponential (of fixed height) of k_j many values, fewer than C(j') for j' > j, j late; also for tuples of all weights with smaller index. So in the candidates nu_j is decided by the nodes of length j + 1. Let b^(n)_j be the mean of nu_j over these nodes and b_j = (1/(j+1)) sum_(n <= j) b^(n)_j, a weight in M. At a node s of length j in T with label set D(s) the mean over d in D(s) of nu_(s,d)(K_j) is at most (number of nodes of length j + 1) b^(n)_j(K_j) <= w(j)^2 b_j(K_j).
As sum_j w(j)^(c+6) b_j(K_j) is finite, for all j >= n >= j_1 the set of d in D(s) with w(j)^c nu_(s,d)(K_j) > 1/w(j) has at most |D(s)| / w(j)^2 elements. **Remove these labels.** It is a tiny part of D(s), and by (F1) still a part at most 1/w(j) of any D'(s) used below. By (F3) no new fixed point arises. Afterwards the tail of the sum from n on is at most sum_(j >= n) 1/w(j).
At levels j not in T the value is decided earlier, and the bound holds for all nodes without removal.
*(a).* Without (A, z) take D'(s) = D(s) minus the small sets for the first i names. (R0), (R1*) hold for l < delta by the construction (choose n_(i+1) so late that on each branch there is, between n_i and n_(i+1), a node at which x_l is possible, for the first i members l of Y cap delta; this exists by (R1*) for C_i and Koenig's lemma [Report 22]; a point which is not fixed out is in at least a quarter of the labels, so the tiny removals do not matter); for l >= delta since x_l(j) is in K_j, not fixed, for almost all j.
So q is a condition below all C_i, M-generic, and M[G] is good. For the clause with an interpretation (r_l), nu*, start with candidates C^l <= r_l, one for each l, which by passing to the part above one node decide nu_j up to the level where the reading begins, and choose l by the averaging of (N'1). Bounding: by (S1) names of functions have a dense set of conditions with a bound in the ground model.
*(b).* Let M' be a good model containing M, (A, z), p and the fusion data, delta' = M' cap omega1. For l >= delta', x_l lies in K^delta' at almost all places. List [delta, delta') as well. In step i we also refute z, for the i-th pair (e', k) of M, above each of the finitely many nodes u of C_i^(n) of length n, by a thinning at finitely many levels from n on. Let a be the set of the first i members of [delta, delta') minus Y.
For l in a, x_l(j) is in K_j for almost all j, so by "late n" (n late also for these finitely many l) the candidate does not fix x_l(j) beyond n.
  Let N(j) be the level at which the candidate decides e'(j). A *promise* y consists of at most |a| points at each level of T in [n, N(j)) which are not fixed in by the candidate. For y and v in {0, 1} say that y *forces* v for j if there is no thinning of the label sets above u at the levels in [n, N(j)), losing at most 4 in the norm, which omits the points of y and after which all nodes decide e'(j) as something else than v.
  *No two promises y, y' force 0 and 1 for the same j:* thin so that the points of y **and** y' are omitted (they are at most 2|a| points, far fewer than the controlled patterns; all are prescribed with the same sign "omitted", so there is no conflict), and then colour, from the top level down to n, so that all nodes above u decide e'(j) alike. The common value differs from 0 or from 1, a contradiction to y or to y'.
  So e_u(j) = "the v which some promise forces" defines a partial function in M. As (A, z) escapes M, there is j in A, j >= k, with not e_u(j) = z(j). So the promise y = (x_l)_(l in a) does not force z(j). Hence there is a thinning D'(s) of the label sets above u at finitely many levels, omitting x_l(j') for l in a, after which e'(j) is decided and different from z(j). This is where the one-sidedness of the coding is used.
  Do this for all u of length n. The label sets D'(s) have more fixed points than D(s); for l < delta these were taken care of (omit the first i members of delta minus Y as well: they may be added to a); for l in a by the promise; for l >= delta' the sequence over all n of the new fixed points is in M', as M' contains (A, z), so for late n they are outside K^delta'_j. For l in Y cap delta' choose n_(i+1) so late that on each branch, after the thinned levels, x_l is possible at some node, as in (a).
  Every l is thus in order: (R0) and (R1*) hold for q. The tiny removals for the names of weights are made in D'(s) too. So q is a condition, M-generic, M[G] is good, and each extension of q has an extension refuting z for (e', k), for each requirement. QED(b)
*(c).* Let S be a Souslin tree, z_0, z_1, ... its nodes of height delta. The step for z_n (LEAN `Souslin.lean`: a condition of M is extended in M, with the same nodes up to a level, so that all late nodes put z_n into the named set) depends on the branch b below z_n, which is not in M. But b is M-generic for S, and S adds no new sequences of length omega. So the sequence of candidates (over n), which is in M[b], is in M. Hence the above applies. QED

**Corollary 2.5.** In every iteration of posets which keep good models, over GCH, cov(M) = aleph1. *Proof.* For g in prod P(j) take a good M with g in M[G], M[G] good. The point masses of g form a weight, so g(j) is not in K^delta_j, hence differs from x_delta(j), for almost all j. So the aleph1 meagre sets {g : g eventually different from x_delta} cover. QED

### 2.4 Cell 9, Q T and Q S: Tr holds (PROVED HERE)

Over L: countable-support iteration of length omega2 with Silver forcing on E1, random forcing on E2, and elsewhere, each cofinally often: Q(omega, Y) with bookkeeping for all Y inside omega1, Miller forcing, and R in the S row.
* All keep good models and satisfy (E) jointly: Silver, Miller (Laver property; (E) for Miller in Report 8, 4a), R, random by 2.2 and Lemma 2 of Report 8; Q by 2.4. So **Tr** by T'.
* ~E by the coding; so 2^aleph1 = c = aleph2 (~X). ~R by 2.5. Me by Miller reals, M by random reals. Hu fails: Miller forcing is almost bounding, the others are bounding.
* **s = aleph1.** Say that a *splits intervals over M* if for each sequence (I_n) in M of finite nonempty sets with min I_n -> infinity there are infinitely many n with I_n inside a, and infinitely many with I_n disjoint from a. A Cohen real over M does. If a does so over M[G] it splits all infinite sets of M[G].
  - Bounding steps (Silver, random, Q): for a name (I_n) in M densely many conditions of M have an interval partition (J_n) in M with each J_n containing some I_i. So each M-generic q preserves the property. R: clear.
  - Miller: at a splitting node s the immediate successors t (with the trees above them shrunk inside M) decide one set I^t each, with min I^t -> infinity along t; the sequence (I^t) is in M, so a contains I^t for infinitely many t, and is disjoint from I^t for infinitely many t; keep those. This is one step of the fusion; every such q keeps good models by 2.2 (a).
  - Limits: a sequence of conditions p_i in M deciding more and more sets I_n gives a sequence in M, so some p_i in M meets the requirement; then as in Lemma 2 (vi) of Report 8.
  By CH the aleph1 ground reals form a splitting family.
* ~Z since b = aleph1; ~Pa since d > aleph1. Souslin trees: kept (T), destroyed by R (S).

### 2.5 Cell 4, Q T and Q S: Tr holds (PROVED HERE, relative to a change of numbers in `FiniteNorm`)

As in 2.4 with a variant fk_w of `fkPoset` in place of Miller forcing. The library poset localises with widths P(j)^eta only, but (L_w) needs w(j)^eta.
**fk_w:** in the definition of the norm (`Norm.lean`, `Nor`) replace the bound "(number of values of f j)^(m+1) <= P(j)" by "<= w(j)"; the bound tower m (k_j) for the number of colours stays. I read each use of P(j) in `Norm`, `Merge`, `Count`, `Numbers`, `Localize`, `Definable`. What is used of the bound is:
(i) (size r b ^2 (j+1))^(2r+2) <= P(j) for b <= j (`size_pow_le`); the proof there gives the bound C(j)^(6r+6) <= m_j, and m_j <= w(j); (ii) 2 (j+1) e <= k_j for e <= j (`mul_le_k`), to absorb 2^(j+1) old nodes; the same holds with L_j; (iii) P(j) >= 1 and the comparison r -> r^(m+1) (`System.nor_pairs`, `Nor.few_values`), valid for any bound.
The statement `lt_k` and the towers concern the number of colours, which is unchanged. So all theorems of `FiniteNorm` hold for fk_w, with localisation for the widths c with w(j) <= c(j)^e for some e. This is (L_w). (E) is 1.1 again. (Checked by reading, not by a build.)
* s > aleph1 by unsplit reals, so Me and M hold. b = aleph1 by almost bounding. The other values as in 2.4.

### 2.6 Cell 2B, Q T and Q S: Tr holds (PROVED HERE)

Over L: Silver on E1, random on E2; elsewhere, cofinally often: Mathias forcing; the two-step iteration of Mathias forcing, with real T, and Q(T, Y), with bookkeeping for Y; R in the S row.
* Mathias forcing has the Laver property (LEAN `CreatureTower/Laver.lean`) and (E) (Lemma 2 (iv)). So Tr, ~R, ~E as before. Mathias reals give s, b > aleph1, hence d, non(M) > aleph1.
* **Z.** Let X be an uncountable set of reals in W = V[G_eta]; it is enough to treat X of size aleph1. Fix clopen partitions A_k of Cantor space into at most k + 1 pieces, each refining the previous one, separating points; z_x(k) is the number of the piece of x. Let r be the first Mathias real added after stage eta. I show that no g in V[G] satisfies: for each x in X, g(m) = z_x(r(m)) for infinitely many m. So X does not have strong measure zero.
  *(i) At r.* Let M be good, X, A in M, x in X minus M. For a name (nu_m) in M of probability measures, nu_m on {0, ..., r(m)}, decide by pure extension (finitely many rounded values): for a stem s of length m and k > max s, nu_m = nu^(s,k) if r(m) = k. For fixed s the measures nu^(s,k), as k grows, have (along each ultrafilter) limits on Cantor space; the atoms of the limit measure along one ultrafilter in M are countably many, and in M. More simply and enough: in M shrink the infinite part so that nu^(s,k), read on each A_i, converges as k grows. This gives a
  measure lambda^s in M. As x is not in M it is not an atom. So nu^(s,k)(z_x(k)) -> 0. Hence outside M the infinite part can be thinned by a diagonal intersection (for all s) such that nu_m(z_x(r(m))) <= v(m)^(-m) for almost all m, for each name in M, where v(m) = 2^(m^2) w(r(m-1) + 1) depends on r(0), ..., r(m-1) only. So t(m) = z_x(r(m)) satisfies
  (T) sum_m v(m)^c nu_m(t(m)) < infinity for all c and all weights nu in M[r] on the sets {0, ..., r(m)}, for some M-generic condition; M[r] is good since Mathias forcing has (L_w).
  *(ii) The tail keeps (T) and goodness jointly.* ((E) is not needed here.) Laver property: slaloms of width m + 1, as in (N'1). Random: means. Limits: (N'2). For the two-step posets: the Mathias real T is covered. Then Q(T, Y) with T dominating a model which contains r: so |T cap (r(m), r(m+1)]| <= 1 for almost all m, and there is c0 with |T cap (r(m) + 1)| <= m + c0 for all m.
  [Report 22] *Rounding.* r is a Mathias real over a model containing w, so r(m) >= w(r(m-1)+1)^m for almost all m. A rounding error of nu_m(t(m)) of at most 2^(-m^3)/r(m) is, multiplied by v(m)^c = 2^(cm^2) w(r(m-1)+1)^c, at most 2^(cm^2 - m^3) for m >= c, and this is summable.
  A name nu_m (rounded to multiples of 2^(-m^3)/(r(m)+1)), together with those before it, has at most C(r(m) + 1) values for almost all m. So by (S2) a condition of M reads nu_m at the nodes of length j(m) = min(T minus (r(m) + 1)), that is, **before** the label at j(m). Only the at most m + c0 levels of T up to r(m) lie below.
  For a node s let h_m(s) be the mean of nu_m(t(m)) over the nodes above s. At the i-th level of T remove the labels d with h_m(s d) > 2^(i+m+e+6) h_m(s) for the e-th name (one factor 2^e for each name [Report 22]; h_m is the iterated mean over the label sets), for all e and all m with j(m) beyond this level. This removes at most a part 2^(-i-4) of the labels, so by (F3) (the patterns at this level have at most i points) norms drop by one and **no new fixed point arises**. Along the remaining nodes nu_m(t(m)) grows over the mean by at most
  the product of 2^(i+m+e+6), i <= m + c0, which is at most 2^(c1 m^2 + c1) for a constant c1 depending on e. The candidates of 2.4 for n in T: for a node u of length n and m with r(m) >= n the mean h_m(u) is at most (number of nodes of length n) times the mean over all nodes. As n is the only member of T in (r(m-1), r(m)], or n <= r(m-1), and there is no branching outside T, this number is at most w(r(m-1) + 1) <= v(m). There are at most m + c0 + 1 such n for each m.
  So the averaged sequence is a weight in the model and all bounds are uniform in n; choose n late. So (T) is kept. The removal is done together with that of 2.4 (a), and the clause with interpretations is as there.
  *(iii) End.* If p forces that g is as described, take M good containing all names, x in X minus M, and q as in (i), (ii). The point masses of g form a weight, so g(m) = t(m) only finitely often. Contradiction.
* ~Pa: d > aleph1. t = aleph1 (t <= cov(M) here: LEAN `CreatureTower/Covering.lean`). c = aleph2 = 2^aleph1. Souslin trees: LEAN for Mathias forcing; 2.4; R in the S row.

* [Report 22] The repairs in this file were entered at 04:25:26 by the author of axioms-check-22.md.

This poset with "place parameter i at the i-th level of T" is the reason why no tower of sets T is needed here, unlike in the library.

### 2.7 Not reached: 6B Q; 10; 12, 12P (unfinished work)

* **6B Q (D, Hu, Me, ~R, M, ~E, Z).** Everything in 2.6 works with Laver forcing for Mathias forcing, *except the value s = aleph1*. The property "neutral" of Lemma S (axioms-8) is preserved by random, Silver and Laver forcing. For Q(T, Y) one needs a passage to a set of nodes of measure bounded away from 0 or 1, decided at an unbounded level.
  Such a passage removes a large part of the labels and creates fixed points which depend on the splitting real a, so they may meet K. The trick of tiny removals needs an error at most 2^(-N^2), N = the number of levels of T below the support of the measure.
  Tried: (1) neutrality; (2) "almost all mass off a, infinitely often": kept by random and Laver forcing by a sketch, but with an error tau fixed in advance; the rate 2^(-N^2) gets lost at Laver nodes of infinite rank; (3) a random over M in place of a, as in LEAN `RandomKept` (s <= non(N)): there the slalom S_delta catches values at a and x_l avoids it. With S_delta = the complement of K^delta the library systems of tests make sense, and random forcing needs the *summable* form of goodness.
  *Next:* prove that Laver forcing keeps the summable form "sum w^c psi_j(a)(K_j) < infinity" for psi in M, a random over M (generalise `RandomKept/Capture.lean`).
* **10, 12, 12P.** non(M) = aleph1, so neither Cohen nor random reals may be added at E2. No iterand is known to me which leaves all late coordinates free and keeps the ground reals nonmeagre. I made no serious new attempt in this round.

### 2.8 Points for a referee

1. 2.2, the remark on properness: iterands are proper only for good M. 2. Lemma 2.3 replaces every use of `Valid`. 3. (F2), (F3). 4. The joint fusion in 2.4, above all (b): the uniqueness of the forced value, and that every l is served. 5. The numbers in 2.5. 6. In 2.6 (i) the convergence, and in (ii) the count of levels.

## 3. Proposed entries (not written to a data file; one author, no second reader)

```yaml
variants:
- {id: tr-axioms11-cell4-power-tree, values: '~BN, ~C, ~Co, C2, ~TC, Tr, ~PF, ~R, ~D, ~Hu, Me, M, ~Z, ~Pa, ~OC, ~O1, X, E, ~O', kind: paper, source: 'axioms-11.md 1: Silver, random and the forcing with good families'}
- {id: tr-axioms11-cell4-plain-tree, values: '~BN, ~C, ~Co, C2, ~TC, Tr, ~PF, ~R, ~D, ~Hu, Me, M, ~Z, ~Pa, ~OC, ~O1, ~X, E, ~O', kind: paper, source: 'axioms-11.md 1: Silver, random and the forcing with good families; collapse of 2^aleph1'}
- {id: tr-axioms11-cell9-qset-tree, values: '~BN, ~C, ~Co, C2, ~TC, Tr, ~PF, ~R, D, ~Hu, Me, M, ~Z, ~Pa, ~OC, ~O1, ~X, ~E, ~O', kind: paper, source: 'axioms-11.md 2.4: Silver, random, Miller and one-sided coding with measured creatures'}
- {id: tr-axioms11-cell4-qset-tree, values: '~BN, ~C, ~Co, C2, ~TC, Tr, ~PF, ~R, ~D, ~Hu, Me, M, ~Z, ~Pa, ~OC, ~O1, ~X, ~E, ~O', kind: paper, source: 'axioms-11.md 2.5: as cell 9, with a variant of the forcing with good families'}
- {id: tr-axioms11-cell2B-qset-tree, values: '~BN, ~C, ~Co, C2, ~TC, Tr, ~PF, ~R, ~D, Hu, Me, M, Z, ~Pa, ~X, ~E, ~O', kind: paper, source: 'axioms-11.md 2.6: Silver, random, Mathias and one-sided coding along Mathias reals'}
- {id: tr-axioms11-cell4-power-souslin, values: '~BN, ~C, ~Co, C2, ~TC, Tr, ~PF, ~R, ~D, ~Hu, Me, M, ~Z, ~Pa, ~OC, ~O1, X, E, O', kind: paper, source: 'axioms-11.md 1: Silver, random and the forcing with good families'}
- {id: tr-axioms11-cell4-plain-souslin, values: '~BN, ~C, ~Co, C2, ~TC, Tr, ~PF, ~R, ~D, ~Hu, Me, M, ~Z, ~Pa, ~OC, ~O1, ~X, E, O', kind: paper, source: 'axioms-11.md 1: Silver, random and the forcing with good families; collapse of 2^aleph1'}
- {id: tr-axioms11-cell9-qset-souslin, values: '~BN, ~C, ~Co, C2, ~TC, Tr, ~PF, ~R, D, ~Hu, Me, M, ~Z, ~Pa, ~OC, ~O1, ~X, ~E, O', kind: paper, source: 'axioms-11.md 2.4: Silver, random, Miller and one-sided coding with measured creatures'}
- {id: tr-axioms11-cell4-qset-souslin, values: '~BN, ~C, ~Co, C2, ~TC, Tr, ~PF, ~R, ~D, ~Hu, Me, M, ~Z, ~Pa, ~OC, ~O1, ~X, ~E, O', kind: paper, source: 'axioms-11.md 2.5: as cell 9, with a variant of the forcing with good families'}
- {id: tr-axioms11-cell2B-qset-souslin, values: '~BN, ~C, ~Co, C2, ~TC, Tr, ~PF, ~R, ~D, Hu, Me, M, Z, ~Pa, ~X, ~E, O', kind: paper, source: 'axioms-11.md 2.6: Silver, random, Mathias and one-sided coding along Mathias reals'}
```
The entries for cells 11 and 11P with a Q-set are those of axioms-9 as repaired in axioms-check-17.md; nothing is changed there.

## 4. End log

* 03:58:16 first version of section 2 finished. 04:02:53 the error in 2.3 (two-sided coding) corrected: 2.3 and 2.4 (Prop.) rewritten, the count in 2.6 (ii) repaired. 04:06:07 axioms-check-17.md read, the remarks on cells 11 and 11P corrected.
* 04:06:43 end. The ten value strings were parsed and matched with the rows of `none.py Tr`: each settles one row which had only the value false.
* No Lean build, lint, tests, web search or memory notes were used. No other file of the repository was changed.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
