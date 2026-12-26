# Property I, part 7b: refuting I from s = c = aleph2 with cov(M) = aleph1

Notation: K, RO form, F1, F2 as in `property-I-6.md`; the spaces X_Gamma, the nodes sigma = x|delta, g_sigma, e_delta,
n_sigma, w_gamma = w^x_gamma, a_gamma = a^x_gamma, s_x, ScP_x as in section 2 of `property-I-2.md`. Labels as in the brief.
Every item marked PROVED HERE still needs a second reader. Times are `date` stamps (UTC, 2026-12-23).

## 0. Errors and corrections first

* **The diamond named in the question is the wrong one.** In the notation of Moore, Hrusak and Dzamonja (*Parametrized
  diamond principles*, PUBLISHED; the definition of the principle was read only as quoted in later papers) the triple
  (M, reals, does not contain) has norm non(M), and the principle for a triple implies that its norm is at most aleph1. But
  s <= non(M), so s = aleph2 refutes that principle. cov(M) = aleph1 belongs to (reals, M, is an element of).
* **d = aleph1 is not available** in these rows, since s <= d. In cell 4 the extra hypothesis is b = aleph1 only.
* **Nothing below refutes I.** Section 8 reduces a refutation in a model with b = s = c = aleph2, cov(M) = aleph1 (cells 2, 2B) to one
  statement (P) and an inaccessible cardinal. Which of the 12 rows of these cells such a model realises was not worked out.
* **Stamps.** Sections 1-3 were thought out together and then written in blocks, so the separate stamps of A, B and C are times of
  writing: B shows no duration although its content was found in the interval of A. Only the total of A, B, C (03:12:15 to 03:22:37)
  is meaningful. That interval contains a compression of my working memory, somewhere between 03:15:44 and 03:19:51, which is not work.
* Section 3 calls M(D) steps with Sacks blocks R_mu; section 8.1 replaces this by a simpler block. Lemma 8 is then not needed.

## 1. What cov(M) = aleph1 and guessing give

**Start 03:12:15** (reading and thinking, together with the first thoughts on sections 2 and 3; written from 03:19:51).

(1a) *What has to be guessed (PROVED HERE).* Let x be a long point of X_Gamma and Y = (y_j) points different from x. If
Y -> x, then for each infinite delta < omega1 the numbers k_delta(j) = n_{x|delta}(y_j) (defined for almost all j not
in the cell of x|delta) tend to infinity, and Y is stopped at delta iff g_{x|delta}(k_delta(j)) is different from
s_x(delta) for infinitely many j. The node x|delta is known when g_{x|delta} is chosen; the infinite set
R = ran k_delta is not. So the invariant is "R is split by g", of norm s, for one x with varying Y.
A guessing principle for it in which the guess depends on delta only gives s = aleph1 (LEAN for the open form:
SplittingDiamond, "implies s = aleph1" is stated in the header of Forcing/ConvergenceModels/SplittingDiamond.lean, whose
proof I did not re-read).
(1b) *A guessed meagre set does not choose g (PROVED HERE).* The relation "the challenge k is in the meagre set N" is
monotone in N. For any g the set of k in omega^omega with g o k almost constant is meagre. So any correct guess N may
be replaced by one containing, for the g one has chosen, all k that defeat g. The guess carries no information about g.
*Exact point of failure of approach A:* cov(M) = aleph1 gives families of aleph1 meagre sets; the kill at a node needs a
splitting real for the challenge, and s > aleph1. The guessing must use the node x|delta, that is, the g_sigma must be
generic over the model in which sigma and the challenge appear. This is approach C.

**End of approach A: 03:20:14.**

## 2. Approach B: length omega1 and the number h

**Start 03:20:14.**

**Proposition 1 (from a PUBLISHED theorem; direct proof PROVED HERE).** If h > aleph1, the limit X of an inverse system
(X^a : a < omega1) of sequentially compact spaces is sequentially compact.
*Proof.* Let (x_j) be points of X. For a < omega1 let O_a be the set of infinite J inside omega such that the images of
(x_j : j in J) converge in X^a. O_a is closed under almost-subsets, and every infinite J contains a member of O_a. As
h > aleph1, some J is in all O_a. The limits are compatible (spaces are Hausdorff), so (x_j : j in J) converges. QED
(PUBLISHED: P. Simon, *Products of sequentially compact spaces*, 1993: h is the least number of sequentially compact
spaces whose product is not sequentially compact. Seen only in search results, not read.)
**Corollary 2 (PROVED HERE).** (i) If h > aleph1, no space X_Gamma refutes I, for any choice of the g_sigma: the levels
X_Gamma|a (a < omega1) are compact and first countable, hence sequentially compact. More generally no counterexample is
an omega1-limit of compacta of character < p, or of weight < s.
(ii) If K refutes I in RO form and h > aleph1, some T_delta = St(B cap RO(2^delta)), delta countable, is not sequentially
compact. This is Lemma 10 of property-I-6.md with p > aleph1, c = aleph2 replaced by h > aleph1 (the conclusion there
"a point of character c" needs p > aleph1).
(iii) h = aleph1 in the model of Theorem A of property-I-2.md, although b = s = cov(M) = c = aleph2 there.
*Consequences for the cells.* In the countable-support Mathias model h = aleph2 (PUBLISHED, standard) with
cov(M) = aleph1 (Laver property) and b = s = aleph2: **there every construction of length omega1 over countable levels
fails, with or without guessing.** So for cells 2 and 2B the Mathias model is the wrong place for this method; one needs
b = s = aleph2 and cov(M) = h = aleph1. In cell 4, h <= b = aleph1 holds automatically.
*Exact point of failure of approach B:* h = aleph1 is necessary for the method. For sufficiency one has (Simon,
PUBLISHED, not read) aleph1 many compact sequential spaces whose product is not sequentially compact; that gives one
sequence without convergent subsequences, but the product has others that converge (change one coordinate at a time).

**End of approach B: 03:20:14.**

## 3. Approach C: a countable-support iteration without Cohen reals (cells 2 and 2B)

**Start 03:22:11** (thoughts on it began in the interval of approach A).

*Plan.* V satisfies diamond (and CH). Countable supports, length omega2. Block beta: first R_beta, the countable-support
iteration of length omega1 of Sacks forcing S; then M(D_beta) (Mathias forcing with an ultrafilter), D_beta a Ramsey
ultrafilter of V_beta[R_beta] with property (*) below. Then Gamma_{beta+1} is Gamma_beta together with all nodes in V_beta
whose proper restrictions are in Gamma_beta. For these, g_sigma is the interval parity of the generic real m_beta, which
dominates V_beta and so splits all infinite sets of V_beta. Unions at limits.
S has the Laver property (standard); so has M(D) for D Ramsey (PUBLISHED, seen in a search result), and countable-support
iterations of proper posets keep it (PUBLISHED). So no Cohen real is added and cov(M) = aleph1, while
b = s = c = aleph2. If every long point can be handled, the final X_Gamma refutes I as in Theorem A.

**Definition.** For a long x and a countable elementary submodel M containing x and Gamma, delta = M cap omega1, Good(M,x)
means: for each A in M, A a set of points of X_Gamma different from x with x in cl(A), some y in A does not extend x|delta
and lies in a_delta.
**Lemma 3 (PROVED HERE).** If Good(M,x) and Y = (y_j) is in M, y_j different from x, then Y does not converge to x.
*Proof.* If it did, apply Good to the tails {y_j : j > m}: infinitely many y_j are in a_delta, whose complement is a
neighbourhood of x. QED

**Lemma 4, points entering cofinally (PROVED HERE).** Let cf(mu) = omega1, and let x in V_mu be long for Gamma_mu with the
nodes x|gamma entering at stages cofinal in mu. Let M0 in V be countable elementary containing the names, and G_mu
generic with M0[G_mu] cap omega1 = delta = M0 cap omega1. Then Good(M0[G_mu],x).
*Proof.* Let mu' = sup(M0 cap mu). Conditions in M0 have supports inside M0, hence bounded by mu'; so everything that
names in M0 say about ordinals below delta is in V_mu'. In particular sigma = x|delta is in V_mu'. Its proper restrictions
enter before mu', at stages cofinal in mu' (elementarity). So sigma enters at the stage mu', and g_sigma splits all
infinite sets of V_mu'. Let A be as in the definition and let R be the set of n = n_sigma(y), y in A cap M0[G_mu] not
extending sigma. R is in V_mu' (it is read off from the traces of A on the clopen sets with index below delta).
It is infinite: for finite F inside delta, elementarity gives y in A cap M0[G_mu], y different from x, outside w_F, and
gamma < delta with y in w_gamma. So some n in R has g_sigma(n) different from s_x(delta), and the corresponding y is in
a_delta. QED

**Strong preservation.** A proper Q strongly preserves x if for each countable elementary M containing Q, x with Good(M,x) and
each p in Q cap M there is an (M,Q)-generic q <= p forcing Good(M[G],x).
*Traces.* If p forces x in cl(A) for a name A of a set of points of X_Gamma different from x, let A\*(p) be the set of
the points z different from x such that for each clopen c containing z some p' <= p forces A cap c to be nonempty.
**Then x is in cl(A\*(p)) (PROVED HERE):** given finite F, some p1 <= p and gamma satisfy p1 forces A cap (w_gamma minus w_F)
nonempty. If no z in w_gamma minus w_F were in A\*(p1), finitely many clopen sets that p1 forces to miss A would cover
w_gamma minus w_F, a contradiction. And A\*(p1) is inside A\*(p). QED
*Hits.* If p is in M and Good(M,x), then by Good applied to A\*(p) there are z in A\*(p) cap a_delta not extending x|delta, a
clopen c in M containing z and inside a_delta (z in a_delta is decided by finitely many sets with index below delta), and p' <= p in M which
forces A cap c nonempty. So **each condition in M has an extension in M that forces a hit for a given name A.** This is
where the uncountable objects x, A are reduced to finite information.

**Lemma 5 (PROVED HERE).** Sacks forcing strongly preserves every long x. *Proof.* Fusion in M: at step n replace each of the
2^n cones by an extension in M which lies in the n-th dense set and forces a hit for the n-th name (or forces that x is
not in the closure). QED
**Lemma 6 (PROVED HERE).** A countable-support iteration of posets that (are forced to) strongly preserve x strongly
preserves x. *Proof.* Successors are clear. For a limit alpha take alpha_n in M increasing to sup(M cap alpha), and build
q|alpha_n as in the proof that properness is preserved, with q|alpha_n forcing Good(M[G_{alpha_n}],x) and names p_n in
M[G_{alpha_n}] for conditions of the quotient. Before passing to n+1 extend p_n inside M[G_{alpha_n}] to
meet the n-th dense set and the n-th hit; this is possible by the paragraph on hits, in V_{alpha_n}. QED

**(\*) for D:** for each long x of Gamma and all points y_j different from x (j < omega), the D-limit of (y_j) is not x.
**Lemma 7 (PROVED HERE).** If D is Ramsey with (\*), M(D) strongly preserves every long x. *Proof.* M(D) is ccc, so each condition
is generic for M. For a name y of a point and a stem t, pure decision gives the point z^t(y) of all clopen c for which some
(t,B) forces y in c, and z^t(y) is the D-limit of z^{t u k}(y). *If y is forced to differ from x, z^t(y) is not x:*
otherwise by (\*) z^{t u k}(y) = x for D-many k; repeating this and diagonalising (D is Ramsey) there is B in D with
z^{t u s}(y) = x for all finite s in B. But some (t u s,B') forces y in w_gamma for some gamma, so z^{t u s}(y) is in w_gamma. Contradiction.
Now let p in M force x in cl(A), and suppose (t,B) <= p forces that no point of A outside the cell of x|delta is in a_delta.
Let A' be the set of z different from x such that for each clopen c containing z no (t,B') forces A cap c empty.
A' is in M. x is in cl(A'): for finite F let y be a name for a point of A outside w_F; z^t(y) is outside w_F, is not x, and is in A'.
Good(M,x) gives z in A' cap a_delta outside the cell, and a clopen c containing z inside a_delta minus the cell. But (t,B) forces
A cap c empty. Contradiction. QED

**Lemma 8, construction of D (PROVED HERE for the points x named in it).** In V_beta[R_beta] there is a Ramsey ultrafilter D
such that (\*) holds for each long x of Gamma_beta which lies in V_beta[R_beta|xi] for some xi < omega1 and is *good*: for all countable
M0 in V containing the names and each p in M0 some generic q <= p forces Good(M0[G],x).
*Proof.* P_beta \* R_beta has a dense subset of size aleph1, so a diamond sequence of V guesses, at delta, names (restricted to delta) for x and
Y = (y_j). Build D_delta in V_beta[R_beta|(delta+1)] decreasing mod finite. At delta let k_j = n_sigma(y_j) be computed from the
guess, sigma = x|delta, and U_i = {j : g_sigma(k_j) = i}. Let t_delta be the first bit of the delta-th Sacks real. Let D_delta be a
pseudointersection of the earlier D_xi, inside U_{t_delta} if this set is positive for the filter they generate,
otherwise inside U_{1-t_delta} if that is positive, and otherwise arbitrary; shrink D_delta to be homogeneous for the
delta-th colouring in a list of all colourings of pairs. These sets generate a Ramsey ultrafilter D.
Let p force D-lim y_j = x. Choose M0 containing the names with delta = M0 cap omega1 a point where the guess is right, and q <= p
generic with support in R_beta inside delta forcing Good(M0[G],x). Put i = s_x(delta); it does not depend on t_delta, as x is in
V_beta[R_beta|xi], xi < delta. For xi < delta and m < omega, x is in the closure of {y_j : j in D_xi, j > m} (D_xi is in D), which is in
M0[G]. So Good gives j in D_xi, j > m, with g_sigma(k_j) = 1-i: U_{1-i} is positive. Extend q by t_delta = 1-i. Then D_delta is
inside {j : y_j in a_delta}, so the D-limit is not x. Contradiction. QED
*Compare Lemma 8 of property-I-2.md:* no Cohen real is needed; the only new real used at delta is one bit.

**Lemma 9, new long points always appear (PROVED HERE).** Let (Q_n) be iterated with full support, length omega, atomless iterands. Order the
conditions by p <=\* q iff for some n every condition of P_n forces p|[n,omega) <= q|[n,omega). Then p -> [p] is a projection onto a sigma-closed
atomless poset H. So under CH, with |P_omega| = aleph1 up to density, there is in V_omega a new subset of omega1 all of whose countable initial parts are in V.
*Proof.* Projection: if r <=\* p with witness n, then r' = p|n followed by r|[n,omega) is below p and =\* r. Sigma-closed: for
p_0 >=\* p_1 >=\* ... with witnesses n_k increasing, let q be p_k on [n_k,n_{k+1}). In block j, q agrees with p_j from n_j on, and
p_j is forced to be below p_k there, so q <=\* p_k. An atomless sigma-closed poset of size aleph1 adds a fresh subset of omega1. QED
So Lemma 6 of property-I-2.md (no new long points) fails at **every** stage of cofinality omega of **every** countable-support iteration,
whatever the iterands. This is the general form of the obstacle A10.
**Lemma 10, some of the new points are good (PROVED HERE).** Let mu be the supremum of the entry stages of the nodes x|gamma
(then cf(mu) = omega1), and let x be in V_mu[H], H a sigma-closed poset of V_mu. Then x is good in V_mu[H] (for sets A in V_mu[H]).
*Proof.* Let M = M0[G_mu] and mu' = sup(M0 cap mu). M cap V_mu, as a countable structure, is in V_mu', so an M-generic decreasing sequence
in H can be chosen in V_mu' (as a sequence of names or indices); a lower bound decides sigma = x|delta and the traces of A below delta, all in V_mu'.
As in Lemma 4, sigma enters at mu', and g_sigma splits the set R. QED
**Lemma 11 (PROVED HERE).** If D satisfies (\*) for all long x of Gamma in V' = V_beta[R_beta], it does so in V'[H] for every sigma-closed H in V'.
*Proof.* Let h force D-lim y_j = x. Build h_xi (xi < omega1) decreasing below h, deciding x|xi, y_j|xi, for each j a clopen set separating y_j
from x, and for gamma < xi a member of D on which y_j is outside w_gamma. The decided parts give x', y'_j in V' with y'_j different from x' and D-lim y'_j = x'.
Contradiction. QED

**Exact point of failure of approach C.** Everything is proved except goodness for the new long points at limits (of cofinality omega
or omega1, including the end of each R_beta), when x is long for some Gamma_mu, mu < alpha, x is in V_alpha and in no earlier V_eta:
*(F) every such x is good in V_alpha.* Lemma 10 gives goodness over V_mu[H] when x is in V_mu[H]. The natural remaining steps are:
(F1) x is in V_eta[H] for some eta < alpha, H the poset of Lemma 9 for the tail [eta,alpha); (F2) goodness passes from there to V_alpha.
For (F2) Lemma 11 supplies (\*) for the later D's, and the limit step would choose p_{n+1} with [p_{n+1}] in the filter fixed
beforehand; this is a sketch, not a proof.
For (F1) I tried: if x is in no V_eta[H], each condition has two extensions, equal on a tail, which force different x|gamma. Choose between them along
omega steps by the digits of a new real c, so that x|delta codes c and cannot be in V_mu. *It fails* because the pairs are chosen inside V_{alpha_n} and depend
on the generic, so c is recovered from x|delta only with the help of the generic, and nothing forbids x|delta in V_mu.
The argument works where the pairs can be arranged in a tree of the ground model with finite branching. For M(D) the
branching is over the stems, hence infinite.

**End of approach C: 03:22:37.**

## 4. Approach D: the new long points directly, by hits

**Start 03:22:37.**
Setting: alpha of cofinality omega, eta_n increasing to alpha, x in V_alpha a new branch with nodes in V_mu, mu < eta_0; M0, and a generic q
built from names p_n in M[G_{eta_n}].
(d1) *One set A at a time (attempt).* q can be made to force infinitely many hits n in an infinite set E_A inside omega for each name A
in M0[G], before sigma = x|delta is known, if e is a coherent sequence. What is needed is g_sigma(n) different from s_x(delta) for
some n in E_A. g_sigma is in V_mu and E_A is new. If all possible hits for A lie in a set R\* on which g_sigma is almost constant
(this happens for an infinite set that no set of V_mu splits, such as those given by the reals m_beta), only the choice of s_x(delta) is left.
*It fails* for two reasons: s_x(delta) may be a function in V_mu of the node sigma and r_x, so it is not free although x is new; and two names
A, A' may ask for opposite values, while Lemma 6 needs one model M that is good for all its A.
(d2) *(F1) in terms of trees (PROVED HERE).* Let mu be as in Lemma 10, H the poset of Lemma 9 for the tail [mu,alpha), and P/H the quotient.
A new long point x of Gamma_mu in V_alpha is an uncountable branch of the tree of nodes of V_mu. So **if P/H, over V_mu[H], adds no new
uncountable branch to that tree, then x is in V_mu[H], and (F1) holds** with eta = mu. By a standard fact this is so if the square of P/H is ccc.
(d3) *Test of the ccc for (P/H)^2, when the tail is a full-support iteration of omega many posets with countably many stems
such that conditions with equal stems are compatible.* A condition is a pair (finite block with stems, tail u with [u] in H). Among uncountably many conditions
q_i, i < omega1, take the same block k and the same stems there. Two tails u_i, u_j are comparable from some k(i,j) on; between k and
k(i,j) their stems may conflict. I tried to seal an antichain at a limit delta: build a lower bound r_delta of a decreasing sequence r_n in M,
with r_n used on [k_n,k_{n+1}), so that every later q_delta is compatible with some q_i, i < delta.
*It fails here:* at step n one must treat all possible stems of u_delta on [k,k_n), infinitely many tasks, each lengthening the stems of
r on [k_n,omega). Finitely many tasks can be done exactly; infinitely many only modulo finite sets, which is not enough. With finitely many possible stems per coordinate
(bounding posets) the step works, but bounded stems give d = aleph1, hence s = aleph1.
So the obstacle is again the same as in Lemma Pi: one step of cofinality omega with infinitely many choices in each coordinate.

**End of approach D: 03:24:28.**

## 5. Approach E: cell 4 (b = aleph1), and Borel's conjecture (2B)

**Start 03:24:28.**
**Lemma 13 (PROVED HERE).** Let D be a nonprincipal ultrafilter on omega and m the generic real of M(D). If D is not Ramsey, M(D) adds a
Cohen real; if D is Ramsey, m dominates the ground model.
*Proof.* Let c colour pairs with no homogeneous set in D. Then each B in D contains pairs of both colours. Below a condition (t,B) with |t| = 2i
we may choose a < b in B, above max t, of any prescribed colour and pass to (t u {a,b}, B minus (b+1)). So the sequence c(m_{2i},m_{2i+1}) is Cohen over V.
If D is Ramsey and f is an increasing function in V, some B in D has consecutive elements b, b' with b' > f(b); m is almost inside B, so the
function "next element of m" dominates f. QED
**Corollary 14 (PROVED HERE).** An iteration of length omega2 with CH at the intermediate stages which uses posets M(D) (or L(D), which always add
dominating reals) cofinally has cov(M) = aleph2 or b = aleph2. (Cofinally many of one of the two kinds; aleph1 many reals or codes appear at an
earlier stage.) **So approach C cannot reach cell 4 with any choice of the ultrafilters.** This also settles the "Canjar" route proposed in
property-I-3.md 1.3 for cell 4 (not for cell 3, where Cohen reals are allowed).
*What cell 4 needs instead:* a poset adding a real r unsplit by V_beta, with neither Cohen nor dominating reals (Blass-Shelah type; PUBLISHED, not read).
The splitting reals for the g_sigma are no problem: **Silver forcing strongly preserves every long x (PROVED HERE):** in the n-th fusion step treat the
2^n assignments s to the first n free places one after the other, extending the common part by the extension found for s in M; it adds splitting reals, is
bounding and has the Laver property (standard).
**Lemma 15, a necessary condition on such a poset (PROVED HERE).** Let r be unsplit by V, U = {A in V : r is almost inside A}, and let all nodes of V be in Gamma. Then for each
Y = (y_j) in V of different points of X_Gamma the subsequence Y|r converges in the space X_Gamma of V[r]. If it is not to be a convergent sequence of the final
space, its limit z must be a short point: z|delta is not in V for some delta < omega1. So U cap **A** is not in V for some countable family **A** in V.
*Proof.* The traces on omega of the clopen sets are in V, so r splits none of them, and Y|r converges to some z. If all z|delta are in V, z is long for Gamma, its neighbourhoods never
change when Gamma grows, and Y|r converges to z in all later spaces. Otherwise z|delta is computed from the countably many traces with index below delta. QED
So U must not be fresh. Posets of the form (sigma-closed) \* M(U), Mathias forcing among them, violate this if all nodes of V have entered. In approach C the
reals of R_beta come first, D_beta is built from them, and the nodes in V_beta[R_beta] wait.
*Exact point of failure in cell 4:* a proper poset that adds an unsplit real, no Cohen and no dominating real, satisfies Lemma 15, and strongly preserves the
long points. For fusion posets with finitely many nodes per step strong preservation is automatic, but these are bounding, and then d = s = aleph1.
Lemma F of approach C is missing here as well.

**What b = aleph2 gives (cells 2, 2B; PROVED HERE).** Take the e_delta^{-1} to be coherent injections delta -> omega. If Y -> x, then k_delta' <=\* k_delta for
delta < delta' (finitely many ordinals change their place, and each is in finitely many W_j). If b > aleph1, some h -> infinity is below all k_delta mod finite, and
for a subsequence J the intervals I_j = [h(j), k_delta0(j)] are disjoint and k_delta(j) is in I_j for almost all j in J, for all delta. So the challenge at each delta becomes a
*bounded* function, one element of each I_j. *Point of failure:* with the Laver property such a function is caught by a small slalom of a model containing (I_j),
but (I_j) and J belong to Y; for a new x they are new reals, so nothing is caught by the model that contains g_sigma.
**Borel's conjecture (2B).** The only relevant sets of reals of size aleph1 are {g_{x|delta} : delta < omega1} and the traces at x. That they are not of strong
measure zero gives one sequence of lengths not covering them; I found no way to use this to split a set R. No result.

**End of approach E: 03:25:19.**

## 6. Approach F: the missing lemma (F) again, with the literature

**Start 03:25:27.**
*Literature.* A. Dow, *An Efimov space with character less than s* (PUBLISHED; the first pages and a word search of the text, arXiv 2012.02758):
finite supports, sigma-centred posets, and Cohen genericity is used for the space. Its Proposition 3 (no new uncountable branches) is what fails for
countable supports. No search result treated Efimov-type spaces with countable supports. This was three searches, not a survey.

*Idea.* The new branches in (F) can be stopped by making the trees Gamma_mu special off their old branches. This needs the number of branches of Gamma_mu to be
aleph1, so 2^{aleph1} must be collapsed in every block: the length of the iteration becomes an **inaccessible cardinal** kappa (which becomes aleph2).

**Lemma 16 (PROVED HERE).** Let mu be the supremum of the entry stages of the x|gamma, H sigma-closed in V_mu, and S(lambda) the countable-support product of lambda
Sacks posets in V_mu[H]. If x is in V_mu[H][S(lambda)], then x is good there: for countable M0 in V containing the names and each p in M0 some generic q <= p forces Good(M0[G],x).
*Proof.* M = M0[G_mu], delta = M cap omega1, mu' = sup(M0 cap mu). The collapse of M is in V_{mu'}. In V_{mu'} choose a generic sequence for the H of the collapse and then
do the fusion for the collapsed product. This gives a lower bound in H and a condition q0 (countably many perfect trees, coded by a real of V_{mu'}) which is
generic for M, with continuous functions on the compact set [q0], coded in V_{mu'}: s -> x|delta, and for each name A in M of a set having x in its closure, s -> R_A(s) = the set of all n_{x|delta}(y), y in A cap M[s] not extending x|delta
(infinite as in Lemma 4; what is read continuously is an increasing sequence of members).
x|delta is in V_mu, as all nodes of x are. So some q1 <= q0 decides x|delta = sigma, and the continuous function is constant on [q1]. "There are sigma and q1 <= q0 with constant value sigma on [q1]"
is Sigma^1_2 in a real of V_{mu'}, so there are such q1, sigma in V_{mu'}. So sigma is in V_{mu'} and enters at mu' (its proper restrictions enter before mu', cofinally).
By compactness of [q1] there is, for each A, a function F_A in V_{mu'} bounding the "next element" function of R_A(s) for all s in [q1]. The real defining g_sigma dominates V_{mu'},
so g_sigma takes both values infinitely often on R_A(s), for all s in [q1] and all A. So q1 forces Good, whatever s_x(delta) is. QED
**Lemma 17 (PROVED HERE).** A sigma-closed poset Q strongly preserves every long x; and it adds no new uncountable branch to a tree of height omega1 with levels of size < c.
*Proof.* First part: a decreasing sequence in M meeting the dense sets and making the hits; take a lower bound. Second (standard): below a condition forcing a new branch build p_s, s in 2^{<omega}, with p_{s0}, p_{s1}
deciding different nodes at one level; the lower bounds p_f, f in 2^omega, extended to decide the branch at the supremum delta of the levels, give c many nodes of level delta. QED

**Hypothesis (Seal).** For each tree T of size aleph1 and height omega1 with at most aleph1 uncountable branches (in the situation below) there is a proper poset Q_T with the Laver property which strongly preserves the long points
of X_Gamma for Gamma = T, and after which no extension preserving omega1 has a new uncountable branch of T.

**Theorem C (PROVED HERE from (Seal) and an inaccessible kappa).** There is a model of b = s = c = aleph2 = kappa and cov(M) = aleph1 in which I fails.
*Proof.* Countable-support iteration of length kappa. Block mu consists of:
 1. Col(omega1, c), so CH holds and |Gamma_mu| <= aleph1;
 2. S(omega2), so c = aleph2;
 3. Col(omega1, 2^{aleph1});
 4. Q_T for T = Gamma_mu;
 5. Add(omega1,1), the countable-condition poset (after another collapse of c if necessary), which adds a diamond sequence;
 6. R_mu, the Sacks iteration of length omega1;
 7. M(D_mu).
Gamma_{mu+1} is Gamma_mu with the nodes of V_mu whose proper restrictions are in Gamma_mu; g_sigma is the interval parity of the real of step 7.
*New long points.* Let x be long for some Gamma_alpha, mu the supremum of its entry stages, so x is long for Gamma_mu and cf(mu) = omega1 (in the current model). Step 3 adds no branch to Gamma_mu (Lemma 17: levels have size aleph1 < c),
so after step 3 it has at most aleph1 branches, all from step 2; step 4 stops all later ones. So x is in V_mu[steps 1, 2], and it is good there by Lemma 16.
*Preservation.* Steps 3 and 5: Lemma 17. Step 4: (Seal). Step 6: Lemmas 5, 6. Step 7: Lemma 7, if D_mu is Ramsey with (\*) for all long x of Gamma_mu. Limits: Lemma 6.
*D_mu.* As in Lemma 8, all long x being now in the model before step 6. The guessing is done with countable M0 in V: given M0 and p, take a generic condition for the steps before 5 forcing Good, then a decreasing sequence in Add(omega1,1), generic for M0[G], of
supremum delta = M0 cap omega1, and let the next value be the true restriction of the names of x and Y to delta (R_mu has size aleph1 under CH, enumerated in M0[G]). So below every p some condition has the right guess at a delta where Good holds. The rest of the proof
of Lemma 8 is unchanged.
*End.* P_kappa has the kappa-c.c., each step is proper, and kappa = aleph2 = c. All nodes enter, so all points of X are long; each is good, so no sequence converges to it (Lemma 3), and the end of the proof of Theorem A applies (no countable pi-character, characters aleph1 < c, so no beta N).
The reals of step 7 dominate and are unsplit: b = s = aleph2. All steps have the Laver property (Sacks products have the Sacks property; sigma-closed posets add no reals; M(D) with D Ramsey; (Seal)), which is preserved, so no Cohen real over V is added and cov(M) = aleph1 (V satisfies CH). QED

**Exact point of failure of approach F: (Seal).** The standard sealing poset (finite conditions, ccc; Baumgartner) makes T special off its branches, but I know no argument that it adds no Cohen real, and finite-condition posets of this kind usually do;
with Cohen reals cofinally cov(M) = aleph2, which is only the case of Theorem A again. Conditions on (Seal):
 * Q_T must add reals, at least when T contains the tree of countable closed subsets of a stationary, co-stationary set E (PROVED HERE): otherwise that tree is unchanged, and shooting a club through E afterwards preserves omega1 and adds a branch.
 * Published posets with countable conditions specialise Aronszajn trees with *countable* levels (Mildenberger and Shelah; from memory, not read). Here the levels have size aleph1.
*Further searches (03:31 to 03:32, results pages only).* C. B. Switzer, *Specializing wide Aronszajn trees without adding reals* (arXiv 2002.08206) treats wide subtrees of trees with countable levels, which does not cover Gamma_mu.
Mildenberger and Shelah have a poset for Aronszajn trees that adds no unbounded reals (abstract level). No result found states (Seal) or refutes it.

**End of approach F: 03:32:31.**

## 7. Approach G: avoiding (Seal) by counting branches

**Start 03:32:31** (first thoughts in the interval of F).
Let T have height omega1 and levels of size < c in W (true for Gamma_mu after step 2 of a block). If no later iteration of the reals used added a branch to T, (Seal) would be unnecessary.
**Lemma 18 (PROVED HERE).** A countable-support iteration over W of Sacks posets adds no new uncountable branch to T.
*Proof.* By induction on the length let x be new at the limit stage alpha of cofinality omega, a name in V_alpha and in no earlier model (cofinality omega1 and one-step cases are similar). At step n of a fusion there are finitely many cones, k say. In each the tail
has infinitely many possible values of x|gamma for a large gamma. Choose 2k different ones, two for each cone, and get two fusion extensions p^0, p^1 of order n for which the finite sets U^0, U^1 of possible values of x|gamma are disjoint. This gives fusions q_f, f in 2^omega,
with disjoint sets of possible values of x|delta for one delta < omega1, so c many nodes at level delta. Contradiction. QED
(g1) *With M(D) steps* the cones of order n are infinitely many (one for each choice of the next element). The construction works if the possible values can be split into two disjoint sets U^0, U^1 of W with pure extensions p^i forcing the tail to
have a value in U^i. *It fails* if in the model of the first coordinates the infinite set Z of values left to the tail is almost inside every member of an ultrafilter of W: then no set of W splits Z, pure extensions of p^0 and p^1 always share values, and the
sets for different f are not disjoint. Such a Z is an unsplit real, which is just what the iteration must add for s = aleph2.
(g2) *Through the quotient P/H of (d3).* H adds no branch to T by Lemma 17, so ccc of the square of P/H would be enough. The sealing step of (d3) needs only finitely many tasks at each n if the stem functions of the aleph1 many conditions q_i are all below one function g of W.
That is so if b^W > aleph1 and H adds no new omega1-sequences. *It fails:* b^W = aleph1 after Sacks reals, and I know the second condition only from p^W > aleph1. But p > aleph1 is impossible once a long point is
in the closure of a countable set of other points (Remark after Theorem A): long points of character aleph1 then are limits of sequences.

**Exact point of failure of approach G:** a limit of cofinality omega of posets with infinitely many pure stems, where the values left over form an unsplit set. This is the same place as (F), now for a tree with small levels.

**End of approach G: 03:38:21.**

## 8. Approach H: proving (Seal) with countable conditions and a dominating real

**Start 03:38:21** (this stamp is the time of writing; the thinking was done since the start of approach G, so G and H are one interval).

### 8.1 A simpler block, without the Sacks reals R_mu
**Lemma 19 (PROVED HERE).** Let x be long in W with the property that below each condition of the sigma-closed poset H' = Col(omega1,2^{aleph1}) x P(omega)/fin of W one can work with a countable M such that Good(M,x). Let D be the generic ultrafilter. In W[H'],
(\*) holds for x: x is not the D-limit of any (y_j), y_j different from x. D is Ramsey.
*Proof.* Let (k,h) force D-lim y_j = x. Take M containing (k,h), Y, x with Good(M,x), delta = M cap omega1, i = s_x(delta). Build (k_n,h_n) in M decreasing below (k,h), meeting the dense sets of M, and numbers j_n increasing, as follows. Given (k_n,h_n),
it forces x in the closure of A = {y_j : j in h_n, j > j_{n-1}} (h_n is forced to be in D). By the paragraph on hits some extension in M forces y_j in c for some such j and a clopen c inside a_delta; take j_n = j, and let the next h be almost contained in h_n (as sets, inside h_n).
Then j_n is in h_0 cap ... cap h_n, so J = {j_n : n} is almost contained in all h_n; with a lower bound k' of the k_n the condition (k',J) is below all (k_n,h_n) and forces y_j in a_delta for all j in J. So it forces the D-limit into a_delta, which does not contain x. Contradiction. The generic D is Ramsey (standard). QED
So the block can be: (1) Col(omega1,c); (2) S(omega2); (3) H', giving D_mu; (4) M(D_mu), with real m_mu; (5) Q_T for T = Gamma_mu. After (2) the levels of T have size aleph1 < c, so (3) adds no branch (Lemma 17);
(4) is sigma-centred and adds none (Lemma 6 of property-I-2.md). Each long x of Gamma_mu is in V_mu[(1),(2)] and good there (Lemma 16). So at step (5) T has at most aleph1 uncountable branches, CH holds, and **m_mu dominates a model that contains T.**

### 8.2 The sealing poset
T is a subtree of 2^{<omega1} (nodes coded so), |T| = aleph1, T in W0, W a larger model with CH, a real dominating W0, and at most aleph1 uncountable branches b_i of T. *Reduction (standard):* choose disjoint final segments of the b_i; T0 is T without these segments but with their least elements. T0 has no uncountable
chain, and if T0 is a countable union of antichains, or has a strictly increasing map on it to the reals, then T has no new uncountable branch in any extension preserving omega1.
Let T = {t_a : a < omega1} (in W0), T^d = {t_a : a < d}; only d in a club where T^d is closed under restriction are used. For a function f on T0 cap T^d and t in T put sup_f(t) = sup{f(s) : s < t, s in dom f}.
*(k1) (PROVED HERE)* If Z is an uncountable set of k-tuples of T0, there is d(Z) < omega1 such that for no finite F inside T0 minus T^{d(Z)} all but countably many u in Z have some u_i above or equal to some r in F ("F kills Z"). *Proof.* Otherwise let F_b, b < omega1, kill Z, F_b outside T^b; let U be a uniform ultrafilter on Z. There are i and uncountably many r_b in F_b
with {u : u_i >= r_b} in U. These r_b are pairwise comparable, an uncountable chain. QED
*Conditions of Q_T:* p = (f,d,Psi): f : T0 cap T^d -> reals strictly increasing, sup_f(t) finite for all t in T, Psi a countable set of promises (Z,e), Z an uncountable set of k-tuples of T0, e in Q^k, such that no finite F outside T^d kills {u in Z : sup_f(u_i) < e_i for all i}. Extension: f, d, Psi grow.
*(k2) Extension (PROVED HERE).* For p, eps > 0 and club many d' there is p' <= p with d(p') = d', the same promises, and sup_{f'} <= sup_f + eps everywhere. *Proof.* Take d' closed under Z -> d(Z) for all sets Z_{j,n,F} = {u in Z_j : sup_f(u_i) < e_i - 1/n, no u_i above a member of F}, F finite in T^{d'} minus T^d (where these are uncountable). Let r_0, r_1, ... be the new nodes. For the j-th promise {r_k : k < j} does not kill, so some
Z_{j,n_j,{r_k : k<j}} is uncountable. Put f'(s) = sup_f(s) + the sum of w(r) over new r <= s, with w(r_k) = 2^{-k-2} min(eps, 1/n_j : j <= k). Tuples of that set satisfy the promise with f', and by choice of d' no finite set outside T^{d'} kills it. QED
*(k3) Control (PROVED HERE).* Let p, D in N, N countable elementary, D dense, F a finite set of nodes outside N, eps > 0. Some p' <= p in N cap D has sup_{f'}(v) <= sup_f(v) + eps for v in F. *Proof.* We may take F inside T0 (if v is in the segment of b_i, use its least element; if that is in N, first extend by (k2) to a domain containing it, and it plays no role afterwards). Let F = {v_1..v_k}, c_i rational in [sup_f(v_i), sup_f(v_i)+eps/4).
Enumerate the countable functions in type omega1 (CH). If the claim fails then, by elementarity, for each b < omega1 there is u^b with members outside T^b, sup_f(u^b_i) <= c_i, such that every f' with index below b belonging to some p' <= p in D has sup_{f'}(u^b_i) > c_i + eps/2 for some i. Let Z = {u^b}. Extend p by (k2) with eps/4 to a domain T^{d'}, d' >= d(Z),
and add the promise (Z, c_i + eps/2). This is a condition; let p' in D be below it. Uncountably many u^b satisfy sup_{f'}(u^b_i) < c_i + eps/2, against the choice of u^b for b above the index of f'. QED
*(k4) Generic lower bounds (PROVED HERE; long, needs a careful second reading).* Let M be countable elementary, p in M, delta = M cap omega1. There is q <= p below a sequence p_m that meets every dense set in M. So Q_T is proper and adds no new omega-sequences of ordinals.
*Proof.* In W0 fix a bijection of T^delta with omega. For t in T and a < delta let v^a(t) be the least restriction of t outside T^a. If all v^a(t) are in T^delta (type 1), the function a -> number of v^a(t) is in W0. The dominating real gives h : delta -> omega above all these functions, up to finitely many a for each t.
Otherwise (type 2) the part of t inside T^delta lies in some T^a, a < delta.
Choose p_m in N_m in M, delta_m = N_m cap omega1 increasing to delta. Let F_m be the set of nodes outside N_m with number at most h(delta_m); it is finite. By (k3) take p'_m <= p_m in N_m in the m-th dense set, controlled on F_m up to eps_m; by (k2) extend it to p_{m+1} with domain containing T^{delta_m}, with increments at most eps_m. The sum of the eps_m is finite.
*Bounds:* let f be the union of the f_{p_m}, t outside T^delta. For type 1, sup at t of f_{p'_m} is the sup at v^{delta_m}(t), which is in F_m for almost all m, so sup_f(t) is finite. For type 2 the part of t inside T^delta is in the domain of some p_m, and nothing changes afterwards.
*Promises:* activate the j-th promise at a stage j when it is present. The set {u in Z_j : sup(u_i) < e_i - 2 eta_j} for a suitable rational eta_j has an uncountable subset avoiding a given finite set A_j of nodes outside T^delta (it is in M, and p_j satisfies the promise; use (k1) and pigeonhole on eta_j). By pigeonhole on countably many possibilities get an uncountable W_j on which
the finite set of exceptional a < delta (type 1), respectively the bound a (type 2), is the same for each coordinate. From then on let eps_m be below 2^{-m-3} eta_j for all active j. Only finitely many steps m are not automatically controlled on W_j. At such steps thin W_j: by (k3), for each choice of one tuple from each active W_j some p'_m in N_m is controlled at all of them as well.
As N_m is countable, one p'_m is controlled on an uncountable part of each active W_j. (Otherwise remove from each W_j the countable parts belonging to the various p', and choose the tuples from the rest.) So W_j is changed finitely often, and all u in the final W_j satisfy sup_f(u_i) < e_i - eta_j.
*End:* let d* be the supremum of delta and the d(W_j) (final W_j, values in the club). Let A_j contain the first j nodes of T0 in T^{d(W_i)} minus T^delta for each i < j (with the current W_i; it changes finitely often). So each node of T0 in T^{d*} minus T^delta is in A_j for almost all j. Extend f to T^{d*} as in (k2), with w(r) below eta_j for the finitely many j with r not in A_j, and summable factors.
For a j-th tuple in W_j the increments are then below eta_j. No finite set outside T^{d*} kills W_j. So q = (f, d*, all promises) is a condition. QED
**Theorem 20 (PROVED HERE from (k1)-(k4)).** Q_T is proper, adds no new omega-sequences of ordinals (so it trivially has the Laver property), and after it no extension preserving omega1 has a new uncountable branch of T. *This is (Seal) except for the strong preservation of long points.*
*Compare the condition in section 6:* reals new over W0 are needed, and the one used is a dominating real.

### 8.3 Preservation of long points by Q_T
**Lemma 21 (PROVED HERE).** Let x be long, Good(M,x), p in M, and let Y be in M a name for a *countable* set of points with p forcing x in cl(Y). Then in the construction (k4) one can also make a hit for Y (and so for countably many such names).
*Proof.* Call c controllable for p0 if for all N containing p0, c, all finite F outside N and all eps there is a controlled p' <= p0 in N forcing Y cap c nonempty. If c is not controllable, the proof of (k3) gives a set Z_c and bounds such that (a small extension of p0) + (the promise Z_c) forces Y cap c empty.
At a step first take, by (k3), a controlled p0 deciding for each member y_j of Y some gamma_j with y_j in w_{gamma_j}; this uses that Y is countable and no new omega-sequences are added. Let A° be the set of z different from x all of whose clopen neighbourhoods are controllable for p0. *x is in cl(A°):* otherwise for some finite G each w_{gamma_j} minus w_G is covered by finitely many c that are
not controllable. By the weights of (k2) the countably many promises Z_c can be added to one extension of p0. It forces Y inside w_G. Contradiction. Now Good(M,x) applied to A° gives a clopen c in M, controllable, inside a_delta and missing the cell of x|delta. Choose the next N in M containing c, and a controlled p' in it forcing Y cap c nonempty. QED
**Exact point of failure of approach H.** Good(M,x) is needed also for *uncountable* sets A: the set A\* of traces, used at the later steps (S(omega2), H', M(D) and Q_T itself), is uncountable. For uncountable A the first step of Lemma 21 fails: aleph1 many gamma cannot be decided by one condition, and the promises Z_c for aleph1 many c cannot be added at once.
The missing statement is
> **(P)** Q_T strongly preserves every long x of X_Gamma, Gamma = T (for all sets A), or: the later steps strongly preserve x if Good is known for countable sets only.

So: **(P) and an inaccessible cardinal imply that I fails in a model of b = s = c = aleph2, cov(M) = aleph1** (Theorem C with the block of 8.1; the points of Gamma_mu are good by Lemma 16, and only step (5) lacks a full proof).

*Two attempts at (P).*
(p1) Let x, p0 be as in Lemma 21 with A uncountable and suppose w_gamma minus w_G is a finite union of non-controllable sets for all gamma < omega1. For countable K the condition p0 with the promises for all gamma in K is a condition p^K and forces A cap w_gamma inside w_G for gamma in K. If some condition forced
uncountably many of the p^K into the generic filter, x would not be in cl(A). *It fails* because an extension r of p0 may violate the promises for all gamma above some bound; then r is incompatible with all large p^K, and restarting from r gives a new G and new promises.
(p2) Build the sequence (p_m) of (k4) in a model over which g_sigma, sigma = x|delta, is still generic; then the set R of possible hits is split automatically, as in Lemma 16. *It fails* because the function h of (k4) must dominate functions given by all nodes of T of length delta, and T contains nodes that entered after sigma.

**End of approach H: 03:39:38.**

## 9. Approach J: tests of the reduction, and the rows it would reach

**Start 03:39:38** (written from 03:40:06).
*Test against Corollary 2.* Steps (3) and (4) together contain Mathias forcing, and in the countable-support Mathias model h = aleph2, which would make every X_Gamma fail. In that model one reflects aleph1 many dense open families to a stage alpha of cofinality omega1, and the next Mathias real lies in all of them.
Here D_mu is generic over V_mu[(1),(2)], not over V_mu. The reals of step (2) are new, a dense open family of the final model reflects to V_mu, and its trace on V_mu need not be dense in V_mu[(1),(2)]. So the argument for h = aleph2 does not apply, and there is no contradiction. But the test shows that **step (2) is
essential**: without it the scheme is refuted by Corollary 2. If (P) holds, h = aleph1 in the model by Corollary 2 (i).
*Test against Lemma 15.* For Y in V_mu, with all nodes of V_mu in Gamma_mu, (y_j : j in m_mu) converges in X_{Gamma_mu} to the D_mu-limit z. It must be a short point. If z were long it would be in V_mu[(1),(2)] (step (3) adds no branch), against Lemma 19. So some z|delta is not in V_mu: consistent, and again possible only because of step (2).
*Rows.* In the model of section 8, 2^{aleph1} = kappa = c, since by the kappa-c.c. subsets of omega1 appear at earlier stages (PROVED HERE given properness). So the only rows in question are the "plain" and "Q" ones; "power" would need a further argument. The steps are Laver-property posets adding dominating reals cofinally; that Borel's conjecture holds
(cell 2B, plain) is a GUESS from the analogy with the Laver and Mathias models and is not used. Souslin trees: not examined.
*Cell 4.* The method does not reach it: h in (k4) comes from a dominating real, and by Corollary 14 M(D) steps give b = aleph2 or Cohen reals. *Point of failure:* a sealing poset and an unsplit real, both without dominating and Cohen reals.

**End of approach J: 03:40:06.**

## 10. Summary table of both sides, from all files

Minutes are differences of recorded stamps. In property-I-2 and -3 both sides were worked on in the same intervals, so those minutes cannot be divided and are not counted for either side. property-I.md has no stamps. property-I-7.md belongs to another worker and has none that I could find.

**Side 1: I holds in some universe with s > aleph1**

| File | Approach | Minutes | Exact point of failure |
|---|---|---|---|
| I-2 (A7, A8, A9) | induction towards c independent sets | shared 22 | each new independent set costs countably many coordinates; uniform splitting of aleph1 many sequences |
| I-3 (a), (c) | uniform splitting over (c+1)^omega; submodels of size aleph1 | shared 20 | families bounded below c at one point; no coherent choice of the limits z_alpha |
| I-4, P1-P14 | cardinal functions, submodels, filters, RO algebra, PFA and tightness, Fodor on X_Gamma | 30 (01:04:48-01:35:20) | quotients K_M do not see the convergent J; pseudointersection needs c dense sets; Split_omega is a ZFC theorem |
| I-5, 2.2 | cells along limits; generic limits; u < g; measurable c; product inside K | 18 (02:15:21-02:33:03) | uniform splitting over a countable product; openness of maps between the K_eta |
| I-6 (a) | PFA, MA with proper posets, OCA, partitions | 5 | reflections have size aleph1, beta N and a convergent sequence need aleph2 decisions; the limit sets L_J meet in pairs but need not be centred |
| I-6 (b) | omega2-iteration catching small counterexamples | 3 | the splitting sets b_alpha need not be independent (example in 2^omega) |
| I-6 (c), (d) | clopen sets splitting almost all fibres; dichotomy | 7 | sets mixing coordinates of D and J are not controlled; the recursion need not end |

Timed: 63 minutes for the side as a whole. But **I-4 is mostly about MA or p > aleph1, which fails in cells 2, 2B, 4** (there p = aleph1). Counting only I-5 and I-6 gives 33 minutes, and these files also use p > aleph1 in places.

**Side 2: I fails**

| File | Approach | Minutes | Exact point of failure |
|---|---|---|---|
| I, section 4 | resolution towers, simple extensions, bookkeeping | not stamped | free bits give beta N; missing bookkeeping at s = c |
| I-2 (A1-A6, A9, A10), I-3 (b), (d) | Theorem A (succeeds, cov(M) = aleph2); base 2^{omega1}; Mathias model | shared 42 | Lemma Pi; new long points (A10) |
| I-4, C1-C20 | MA fragments, diamond with G_delta cells, resolutions, converging clopen sets | 31 (00:32:09-01:03:08) | (KH), later (KH\*); for t > aleph1, not for these cells |
| I-6, section 4 | ZFC construction from not CH by simple extensions over 2^{omega1} | 9 | colouring condition against c kills; kills at points of uncountable character at stages of cofinality omega1 |
| I-7b A, B, C | guessing for cov(M); the number h; countable supports without Cohen reals | at most 10, at least 6 (03:12:15-03:22:37, less the compression) | the guess must know the node; h = aleph1 is necessary; new long points at limits of cofinality omega (F) |
| I-7b D, E | hits at new points; cell 4, Borel's conjecture | 2.7 (03:22:37-03:25:19) | ccc of the square of P/H; an unsplit real with neither Cohen nor dominating reals |
| I-7b F | inaccessible length, collapse and sealing | 7 (03:25:27-03:32:31) | (Seal), afterwards reduced in H |
| I-7b G, H | counting branches; sealing poset with promises | 7 (03:32:31-03:39:38) | (P): strong preservation of long points for uncountable sets A |
| I-7b J, table, rechecks | tests; rows; cell 4 | from 03:39:38 to 03:40:50 | cell 4: no sealing without a dominating real |

**For cells 2 and 2B** the point of failure is now one statement, (P), plus an inaccessible cardinal. That is an unfinished proof, not an exhausted search: (P) should be tried before these rows are listed as open.
**For cell 4** this file has only about 3 minutes of its own (D, E, J in part); A and B apply to it too. **The standard is not met separately for cell 4.**

**Time of this file:** 03:12:15 to 03:40:50, gross about 29 minutes. Without the compression interval (at most 4 min 7 s) at least 24 minutes remain, including writing, searches and this table.

This file was written by Claude (Anthropic's AI model).
