# Parcel menger-alpha: Mp, Al, the Miller principles and small hitting

Status labels: PROVED HERE, PUBLISHED (read), PUBLISHED (not read) = known from memory or from a quotation
in another paper, LEAN, OPEN. No proof in this file has had a second reader, and none of it is in Lean unless marked.
b, d, r, s, t, g, u and cov, non of M (meagre) and N (null) are the usual cardinals.

## 1. Table

Principles: SH = Laver small hitting, MR = Miller reaping, MG = Miller grouping, MA* = Miller approximation.

| Model | SH | MR | MG | MA* | Mp | Al | reason for Mp | reason for Al |
|---|:-:|:-:|:-:|:-:|:-:|:-:|---|---|
| 1, 5a | T | T | F | F | F | F | CH (LEAN) | CH (LEAN) |
| 2, 5b | T | F | F | T | F | F | cov(M)=c | b=aleph1 |
| 3 | T | F | F | T | F | F | cov(M)=c | b=aleph1 |
| 4, 8, 12 | F | F | T | F | F | F | b=d=c | t=b=c |
| 6 | F | F | T | F | F | F | b=d=c | t=b=c |
| 6b, 7a | F | F | T | T | F | F | b=d=c | t=b=c |
| 7b | F | F | ? | T | F | F | b=d=c | s=b=d=c |
| 9, 9a | F | F | F | F | F | F | d=aleph1 | b=aleph1 |
| 9b, 9c | F | F | F | F | F | F | cov(N)=c, so r=c | b=aleph1 |
| 9d, 9e | F | F | F | F | F | F | b=d=c | cov(N)=b=d=c |
| 10 | F | F | T | ? | F | F | cov(M)=c | b=aleph2<d |
| 11, 11a | T | F | T | T | F | T | b=d=c | SH and b>aleph1 (LEAN) |
| 13, 13a | T | T | T | T | T | F | Miller principles (LEAN) | b=aleph1 |
| A, A1 | F | F | F | F | F | F | cov(M)=c | b=aleph1 |
| B, B1 | T | T | F | F | F | F | d=aleph1 | b=aleph1 |

**Mp and Al have no blank left.** Status of the values:
* Mp false: every reason gives d <= r, and then PUBLISHED (read) (section 3). Under CH also LEAN
  (`TbeOp0145.not_menger_productive`). Mp true in 13, 13a: LEAN (`menger_product_of_miller`, `mengerProductive_of_miller`).
* Al false: PROVED HERE (section 4), LEAN under CH (`AlphaImplications.not_twoOne`). Al true in 11, 11a: LEAN (`twoOne_of_laver`).
* The two ? are not needed for any of the fourteen properties. See section 7.

## 2. The four principles

**2.1 MR <=> r = aleph1.** PROVED HERE. MR asks for at most aleph1 infinite sets such that each x contains or misses one of
them exactly. Given an unreaped family of size aleph1, close it under removing finite sets. The converse is immediate,
and r is uncountable.
Consequence: b, cov(M), cov(N) <= r (PUBLISHED, not read; Blass, Handbook, Section 3), so MR gives b = cov(M) = cov(N) = aleph1.

**2.2 MG <=> g > aleph1.** PROVED HERE.
(<=) Let d be one of the families in MG and G_d = {infinite b : b is almost contained in a member of d}. It is closed under
almost subsets. For an interval partition let f(n) be the end of the first interval that begins after n. Some a in d contains [n,f(n)]
for infinitely many n, so contains infinitely many intervals. So G_d is groupwise dense. A point of the intersection of
aleph1 of the G_d is the set required.
(=>) Let G be groupwise dense and f a function. Choose a partition [i_k,i_{k+1}) with f(i_k)<i_{k+1}. A union of infinitely many of its
intervals is in G and contains [i_k,f(i_k)] for infinitely many k. So G satisfies the hypothesis of MG, and a set
almost contained in members of aleph1 such G lies in all of them.

**2.3 g <= d.** PROVED HERE. For f in a dominating family let G_f be the X that miss [n,f(n)] for infinitely many n. These are
groupwise dense, and no X is in all of them, since n -> min(X\n) is dominated by some f. So MG => d > aleph1.

**2.4 A criterion for g = aleph1.** PROVED HERE. If the reals are an increasing union of proper subsets R_xi (xi<omega1), each closed under
join and Turing reducibility, then g = aleph1. Let G_xi be the infinite X with no infinite subset in R_xi. Every
X is in some R_xi and so not in G_xi. G_xi is groupwise dense: given a partition (I_k) in R_eta, eta >= xi, take x not in R_eta and
K = {codes of x|n : n}. Every infinite subset of K computes x. If Z in R_xi were an infinite subset of the union of I_k, k in K, then
{k : Z meets I_k} would be an infinite subset of K in R_eta.
This is the hypothesis of the library lemma `not_isQSet_of_increasing_union`. It applies to any extension by at least aleph1 Cohen
or random reals (split the index set into an increasing omega1-union), and to finite-support iterations of ground-model
Suslin ccc posets such as A and A1 (split omega2; uses that sub-iterations are complete suborders, as in
`universe-combinations.md`). It gives MG false in 2, 3, 5b, 9b-9e, A, A1.

**2.5 MR and MG together** say r = aleph1 < g. Then g <= d by 2.3, r < d gives r = u (Aubrey), so u < g. Conversely u < g with
c = aleph2 gives both. That g <= b^+ (Shelah) and u < g => g = d = c, b = u (Blass) then give c = aleph2. The last three facts are PUBLISHED (not read).
So the expected claim "MR + MG give u < g and c = aleph2" is right, given these citations.

**2.6 MA* => d > aleph1.** PROVED HERE. If D has size aleph1 and every d is <= some b in D everywhere, let F(a) = D for all a.

**2.7 MA* is not d > aleph1.** PROVED HERE: *if c = aleph2 and cov(N) > aleph1 then MA* fails.* List the sequences as a_alpha and the
functions as d_delta (alpha, delta < omega2). Let h(n)=2n. Let F(a_alpha) consist of max(d_delta,h), delta <= alpha, and all finite
modifications of h. Suppose d = d_delta works. Only aleph1 of the alpha are below delta, so there is an x outside all the null sets
{x : x and a_{alpha,n} agree below 2n for infinitely many n}, alpha<delta. For alpha >= delta the function max(d_delta,h) defeats
a_alpha. For alpha < delta a finite modification of h does. So MA* fails in 4, 6, 8, 12, 9b-9e, A, A1. In 9b, 9c we have d > aleph1.

**2.8 MA* holds after Cohen forcing** (2, 3, 5b). PROVED HERE. Let F be given. There is a set S of aleph1 coordinates such that F(a) is in V[G_S]
for a in V[G_S], as CH holds there. Let d in omega^omega be the Cohen real of a block of coordinates outside S. Any x lies in V0[d][c'] with V0=V[G_S]
and d, c' Cohen. List conditions (s_n,p_n) in V0 with |s_n|=n so that every condition has an extension (s_n,p_n) in the list. For each j
take a decreasing sequence below (s_n^j,p_n) deciding all of x, with result x_{n,j}, and let a_n be a limit of
x_{n,j} for j in an infinite set J_n. Let b be in V0 and extend a condition to some (s_n,p_n). Take j in J_n above b(n) with x_{n,j}, a_n equal below b(n).
An extension of (s_n^j,p_n) forces d(n)=j>b(n) and x = a_n below b(n).

**2.9 MA* holds after sigma-centred iterations over CH** (6b, 7a, 7b). PROVED HERE, using the standard fact that a finite-support iteration of length
less than (2^aleph0)^+ of sigma-centred posets is sigma-centred. Reflect F to a stage alpha of cofinality omega1 with
F(a) in V_alpha for a in V_alpha. Let d dominate V_alpha (b > aleph1). Any x appears by a stage beta<omega2, and the poset P from alpha to beta is the union of
centred sets P_k. For each k there is z_k such that no p in P_k forces x|m != z_k|m for any m, by compactness of 2^omega. Let a_n = z_{k(n)}, where
k(n) takes each value infinitely often. Given p and b in V_alpha, extend p to p' deciding N with b(n)<d(n) for n >= N. If p' is in P_k, take n >= N with k(n)=k. Then p'
does not force x and a_n to differ below b(n).

**2.10 MA* holds in 11, 11a.** PROVED HERE from Laver's lemma, PUBLISHED (not read). Zdomskyy's Lemma 2.4 is the Miller version (read), and he says it is
almost a repetition of Laver's Lemma 14. The lemma: given a name x and p there are p' <= p and finite sets U_s of reals, s in p'(0), such that for each eps and almost all successors t of s,
p' restricted to t forces x to be within eps of U_s. Reflect F to alpha, let l be the next Laver real, let N code (s,i), and put
d(N)=l(|s|) if s is an initial segment of l and 0 otherwise. Let a_N be the i-th element of U_s. For b in V_alpha and any node s, all but finitely many
successors j satisfy j > b(code(s,i)) for all i and make x agree with some element of U_s that far.
MA* in 13, 13a is LEAN (`MillerPrinciples` certificates).

**2.11 MG in 11, 11a**: g = c in the Laver model. PUBLISHED (not read), recalled from Blass's Handbook table; my search did not reach the table. No other value uses it.
MG in 4, 6, 6b, 7a, 8, 10, 12 follows from t <= h <= g. MR in 13, 13a is LEAN; in B, B1 it holds because Sacks forcing preserves P-points, PUBLISHED (not read).

**2.12 SH.**
* CH => SH, trivially.
* **SH => s = aleph1.** PROVED HERE. The graphs of characteristic functions in omega x 2 are omega-hitting. An omega-hitting subfamily gives a splitting family.
* **SH => cov(N) = aleph1.** PROVED HERE. Let |I_k| >= 2^k be disjoint and H the infinite B with sum |B cap I_k|/|I_k| finite. It is omega-hitting. If
  cov(N)>aleph1, a random choice a(k) in I_k gives an infinite set almost disjoint from any aleph1 given members.
* SH does not bound non(M) or b (11), and holds with cov(M)=c (2).
* **A preservation lemma.** PROVED HERE. Say P is *tame* if for each name A of an infinite set there is a countable family in V such that every B hitting all its
  members infinitely is forced to hit A infinitely. Finite-support ccc iterations of tame posets are tame. At a successor,
  replace the countable family of names by countable families. At a limit of cofinality omega, let A_n = {k : some q with q|delta_n in G puts k in A}, and take the union of the families for
  the A_n. If p in P_{delta_n} forced B cap A to be below m, a k>m in B cap A_n would give a compatible q. Cohen forcing is tame:
  use {k : some q<=p puts k in A}, p in P.
* **Hechler forcing is tame** (conditions (s,F), F: omega^{<omega} -> omega, next value at least F(sequence so far)). PROVED HERE. Let a_k = min(A\k). Call s good for k if for
  some j no (s,F) forces a_k != j. Let good nodes have rank 0, and give s a rank if infinitely many s^i have smaller rank. Every s is
  ranked, since otherwise some (s,F) has only unranked extensions, but one of them decides a_k. By induction, every s not good for k has a countable family such that B hitting it is
  not forced by any (s,F) to miss A above k: either infinitely many s^i have such families, or infinitely many are good with values j_i, and j_i -> infinity because s is not good; use {j_i}.
  If s is good for almost all k, with values j_k >= k, use {j_k}.
* **Hence SH holds** in every finite-support iteration of length omega2 of Cohen and Hechler forcing over CH, and in 2, 3, 5b. Reflect an omega-hitting H
  to an omega-hitting H cap V_alpha, cf(alpha)=omega1, of size aleph1 (for 3, to aleph1 coordinates). It stays omega-hitting.
* **SH in B, B1, 13, 13a.** PROVED HERE. Let N be a countable elementary submodel and B hit every infinite set of N. For Sacks and Miller forcing and p in N there
  is an N-generic q <= p forcing that B hits every infinite set of N[G]. In the fusion each new node r in N is extended inside N to put some
  k in B cap {k : some r'<=r puts k in A} into A. At limits of countable-support iterations do the same at the stages delta_n. Then reflect as above.
* SH in 11, 11a: LEAN (`smallHittingIn_laver`, `exists_ctm_laver_large_power`). False elsewhere by the two implications (s>aleph1 or cov(N)>aleph1).

## 3. Mp

* **d <= r => not Mp.** PUBLISHED (read): Szewczak-Tsaban, arXiv 1603.03361, Theorems 2.7, 3.2, 3.3; I followed the proofs. d <= r is *equivalent* to the existence of a bi-d-unbounded set, their
  source of counterexamples. It covers CH, d=aleph1, b=d, cov(M)=c, cov(N)=c, and singular d.
* **add(Menger) < d => not Mp.** PUBLISHED (read the statement and part of the proof): Szewczak-Tsaban-Zdomskyy, arXiv 1903.03170, Section 2.
* **So Mp => r = u < d = add(Menger)**, with d regular. This does not follow from r < d: in the Blass-Shelah model with u = nu < d = delta, Mp fails (same paper, Theorem 2.16).
* **MR + MG + MA* => Mp.** LEAN.
* The gap: H- is "d <= r or add(Menger) < d", H+ is MR + MG + MA*. MR + MG alone is u < g with c = aleph2. Whether u < g suffices is Question 1.2 of Zdomskyy
  (arXiv 1806.10385, read), and is asked again in arXiv 1903.03170. The library lists it as `menger-powers-under-u-less-than-g`. One web search found no answer.
  Hence "MR + MG => MA*" would answer that published question, and I did not settle it.

## 4. Al

**4.1 Reduction.** Al fails as soon as there is a family J of infinite subsets of a countable set W such that I = {A : A almost disjoint from all members of J}
is *alpha2* (for A_i in I infinite there is B in I with all B cap A_i infinite) but not a P-ideal. The space is W with isolated points and one more point whose neighbourhoods
have complements covered by finitely many members of J and a finite set. Below W = {(n,m) : m >= n}, C_n are its columns and phi(n,m)=m, which is finite-to-one.
All members of J will be graphs of functions on omega, so C_n is in I, and I is not a P-ideal if for every f some member of J is above f infinitely often.

**4.2 Unbounded tower => not Al.** PUBLISHED (read the statement): Nyikos, quoted in Miller-Tsaban, arXiv 0910.4063. PROVED HERE directly. Let T_xi (xi<b) be almost decreasing
with n -> next(T_xi,n) = min(T_xi\n) unbounded, and J_xi = {(n,next(T_xi,n))}. Let A_i in I be infinite. The T_xi have no pseudo-intersection, so for one xi all phi(A_i)\T_xi are infinite. Let
B be the union of A_i cap phi^{-1}(omega\T_xi) minus finite sets F_i. For gamma >= xi, J_gamma cap B is finite because T_gamma\T_xi is. For gamma<xi choose the F_i to work for these
fewer than b many gamma.

**4.3 t = b or b < d => unbounded tower.** Folklore. PROVED in Miller-Tsaban, Lemma 2.2 (read), for b<d. For t=b, build T_xi inside a pseudo-intersection of the
earlier ones, thin enough that next(T_xi,.) is not dominated by the xi-th function of an unbounded family.
**So Al => aleph1 <= t < b = d.** In particular b = aleph1 refutes Al.

**4.4 Theorem.** PROVED HERE. Suppose b = d and some omega-hitting family {E_beta : beta<b} of subsets of omega has no *hitting* subfamily of size less than b
(hitting: every infinite A has infinite intersection with a member). Then Al fails.
*Proof.* Let f_beta (beta<b) be a dominating scale. For gamma<b choose A_gamma infinite and almost disjoint from E_beta, beta<gamma, and J_gamma = {(n, min(A_gamma \ f_gamma(n)))}
(with f_gamma(n) >= n). Given infinite A_i in I, replace those with infinite intersection with a column by that intersection X_i. The others lie, mod finite, below
one f_{beta0}. Take beta with E_beta hitting all phi(X_i), and delta > beta, beta0. For gamma >= delta, J_gamma has finite intersection with phi^{-1}(E_beta), as A_gamma cap E_beta is finite,
and with the region below f_{beta0}. So the union B of the X_i cap phi^{-1}(E_beta) and the other A_i, minus finite sets F_i that serve the gamma<delta, is as required.

**4.5 Consequences.** PROVED HERE.
* **s >= b => not Al.** If b<d use 4.3. Otherwise s=b=d. (The graphs of 2.12 do not suffice: those of the two constant functions already form a hitting family.)
  Let tau_j list, for m=1,2,..., all binary strings of length m, so |tau_j| -> infinity and every z in 2^omega extends infinitely many tau_j. On the countable set
  of all strings, put in level n those of length n. For an interval partition P let E_P be the strings sigma whose level n lies in the block P_j and which extend tau_j.
  *omega-hitting, with d sets.* Let P range over d partitions such that for every P0 almost all blocks of some P contain a block of P0. Thin each A_i to a sequence converging to
  some z_i. Choose P0 so that for each i almost every block P0_l has a level containing a member of A_i that agrees with z_i up to |tau_l|. For a P dominating P0, E_P contains a member of A_i from block j
  for almost every j with tau_j an initial segment of z_i.
  *No hitting subfamily of size <s.* Given fewer than s partitions, for each P and q let S_{P,q} be the set of n whose tau_j (n in P_j) has q-th digit 1. Some infinite X is split by none of them.
  So along X the strings tau_j for P converge to a point z_P. As s <= c there is a z different from all z_P. Then {z|n : n in X} is almost disjoint from every E_P. Apply 4.4.
* **cov(N) >= b and (c = d or non(N) <= d) => not Al.** For c = d use the family H of 2.12. In general use sets B with |B cap I_k| <= |I_k|/g(k), g -> infinity.
  Fewer than b of them are missed by a random selection from a sparse set of I_k. A nonnull set of random B, for each of d partitions, with density 1/(j+1) on the
  j-th block, gives an omega-hitting family of size max(d,non(N)).
* **Al => t < b = d and s < b**, and with c = d also cov(N) < b.

**4.6 Positive side.** PROVED HERE, sharpening `one_of_two_of_smallHitting` (LEAN): *if every omega-hitting family has a hitting subfamily of size less than b, then Al.* Let I be alpha2
with columns C_n in I. The sets B for which some V in I almost contains every B cap C_n form an omega-hitting family (Dow; in the Lean proof). Let G be a
hitting subfamily of size <b, with V_B for B in G, and let f dominate n -> max(B cap C_n \ V_B). If {(n,m) : m >= f(n)} were not in I, some J in I^perp would lie infinitely above f with finite
columns. Some B in G hits J there, and then V_B cap J is infinite, a contradiction.

**4.7 Exact form.** If b = c (in particular if c = aleph2 and b > aleph1): **Al <=> every omega-hitting family has a hitting subfamily of size less than b.** By 4.4 and 4.6. Call the right side HS.
In ZFC, HS => Al => (b = d, and HS for families of size at most b). The gap needs b = d < c. SH + b>aleph1 => HS.
I do not know whether HS gives SH when b = aleph2; the step missing is from hitting to omega-hitting subfamilies.

**4.8 cov(M) does not decide Al.** By 2.12 the iteration of Hechler forcing over CH has SH and b = add(M) = c = aleph2, so Al holds with cov(M) = c. Al is not special to Borel's conjecture.

**4.9 Mp and Al exclude each other**: Mp => b <= r < d, Al => b = d.

## 5. Implications in ZFC (rules)

With Hu: b>aleph1, Me: d>aleph1, R: cov(M)>aleph1, C: t>aleph1, D: s=aleph1.

* ~Hu => ~Al.   ~Me => ~Mp.   Mp => ~Al.
* SH, Hu => Al.   SH => D.   BN => SH, MR.
* MR => ~Hu, ~R (hence ~C).   MG => Me.   MA* => Me.   C => MG.   MR, MG, MA* => Mp.   MR, MG => c=aleph2.
* With c = aleph2:  ~D => ~Al.   Hu => ~Mp.   R => ~Mp.   ~MR => ~Mp.   MA* => cov(N)=aleph1.

## 6. Over the 101 rows

**Al.** False in ZFC in both CH rows and cells 3, 4, 7, 8, 9, 10, 11, 11P, 12, 12P (b=aleph1). With c = aleph2 also false in cells 1, 2, 2B, the t>aleph1 rows and the MA rows (s>aleph1).
Only cells 5, 6, 6B can have Al when c = aleph2.
* Cell 5, power T and plain T: both values occur. True: Hechler (4.8). False: iterate Hechler and random forcing, so cov(N)=c; s stays aleph1 by Judah-Shelah, PUBLISHED (not read).
* Cell 5, plain S: true in the Hechler model with countable-trace posets. That property gives tameness, by the sets E_p in `universe-combinations.md`.
* Cell 6: false in 9d, 9e and in both r/MA models (cov(N)>=b=d, non(N)=aleph1). I have no model with Al.
* Cell 6B: true in 11, 11a (both T rows). I have no model without Al.
* Other rows of 5 and 6B were not examined.

**Mp.** False in ZFC in both CH rows and cells 11, 11P, 12, 12P. With c = aleph2 it can hold only in cells 4, 9, 10 (b = cov(M) = aleph1 < d).
* Cell 10, plain T: both values occur. True in 13. False in the Blass-Shelah model with nu=aleph1, delta=aleph2, a sigma-centred finite-support iteration of length omega1 over Cohen reals, which has no
  uncountable Q-set by method 2 of `universe-combinations.md`.
* Cell 10, power T: true in 13a.
* Cell 9: false in 9b, 9c. Cell 4: nothing known.

If c > aleph2 is allowed, the rows with b>aleph1 or cov(M)>aleph1 are not decided in ZFC by these arguments. For Al one would need s<b with s>aleph1, for Mp r<d with r>aleph1.

## 7. Not settled

1. MR + MG => Mp (equivalently for this purpose, u<g => Mp when c=aleph2). A published question.
2. MA* in Model 10 (c = aleph_{omega+1}). The argument of 2.7 needs every d to be undominated by F(a) for only aleph1 many a. The argument of 2.8 fails if x is random over the
   small model and codes d. Mp and Al are false there anyway: the first omega2 Cohen reals stay unbounded for posets of size aleph1, so b=aleph2, while cov(M)=c.
3. MG in Model 7b. It may depend on the ultrafilters U_alpha chosen in the iteration.
4. Al in cell 6 (positive) and cell 6B (negative); whether HS is SH; the gap in 4.7 when b=d<c.
None of 2-4 was compared in difficulty with cell 2 of `universe-combinations.md`.

## 8. Suggested additions to the working list

HS (hitting subfamilies of size <b), existence of an unbounded tower, s<b, cov(N)<b, cov(N)=aleph1, r=aleph1, g>aleph1, r<d, add(Menger)=d, and MA* as its own principle.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
