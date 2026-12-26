# Check of the sketch "graded fullness for the Q-set rows"

Object: the last section of `ostaszewski-lean-notebook.md` (2026-12-23, third part). Independent reading on paper; nothing was compiled. "PROVED HERE" = my proof, no second reader. LEAN = declaration read. V, B, A, e, C = Cnd, T, delta as there. A *code* c is a finite set of pairs (a,n); Cov(c) is the union of the sets U(a,n); it is compact, open and countable. "E is near (a,n)": E is contained in U(a,n).

## Result

| item | verdict |
|---|---|
| 0 codePoset does not meet dense sets | CORRECT |
| 1 definitions, F+ implies full | CORRECT |
| 2 diamond gives F+ for each tower | CORRECT, details in 2 |
| 3 posets which meet dense sets | CORRECT |
| 3 codePoset, step at row delta | CORRECT; but `Meets` and `exists_next` do **not** "stay as they are" in Lean (3.3) |
| 4 limits | CORRECT, proof in 4 |
| 4/5 treePoset | works; proof in 5 (transfer lemma) |
| 5 forcing with the Souslin trees themselves | **FALSE in general**: counterexample in 6. Replace `treeStage` by `treePoset` |
| wide trees (uniformity rows) | **GAP** in the sketch: not covered, as they do not meet dense sets; closed in 7 |
| 6 filter Miller | no claim to check |

With 5 and 7 the programme works on paper: F+ in the ground model, kept by all iterands and at limits, gives a full system in the last model, and so N fails in the Q-set rows whose iterands are of the kinds treated here (see 8).

## 1. Search for a contradiction
* b > aleph1 excludes a full system? The Q-set rows have d = aleph1, so nothing follows.
* In V a full system makes no trouble for an uncountable Q-set that I could find: the Q-set is a set of reals coded along B, and T is a space on omega1 which is not second countable. I know no theorem "Q-set implies N", and searched none beyond the notebooks.
* For "each Souslin tree keeps full systems" the search succeeds: section 6.

**F+ implies full: CORRECT.** Y unbounded; Z = {(m,0,0,E) : E in Y} is wide; take a good N with Y in N. For a >= delta and n there is E in Y near (a,n). Smallness of Y is not used.

## 2. Ground model (PROVED HERE)
B is any tower as in `IsTower`. Its last clause gives, for g : omega to omega, a row i such that for almost all x in B_i all y > x in B_i have y > g(x).

**2.1 Guessing.** T will be defined by recursion from B and the diamond sequence (D_d). Afterwards let P be a parameter. Take M elementary in H(theta) with B, T, P, omega1 in M, omega1 a subset of M, |M| = aleph1; code (M, membership, the function from omega1 to the codes of the ordinals) by a subset of omega1. For club many d the countable part M_d coded below d is elementary in M and M_d n omega1 = d; for stationarily many of them D_d is the code of M_d. For Z in M_d the set Z n M_d = Z n (omega x d x omega x [d]^{<omega}) can be computed from D_d alone, by collapsing: all these tuples are fixed by the collapse. So at stage d we can read off a countable list L_d of sets of such tuples, without knowing T or P. (If D_d is not such a code, L_d is empty.)

**2.2 Tasks.** Z* in L_d is *active* at a >= d if for each code c below a and each k there are x >= k in B_d and (x,i,z,E) in Z* with E missing c and B_d - (x+1) contained in B_i - z. Call such a tuple *suitable* for d. Only those Z* which are active at d are kept as tasks.

**2.3 Start.** *At a right guess d, each wide Z in M_d gives an active Z* = Z n M_d.* Let c be a code below d. It is in M_d. In M_d choose m -> (i_m,z_m,E_m) with (m,i_m,z_m,E_m) in Z and E_m missing c; i* = sup i_m; g(m) >= z_m with B_{i*} - g(m) contained in B_{i_m}; a row r >= i* in M_d with the gap property for g. For almost all x in B_d: x is in B_r, and each y > x in B_d is in B_r and in B_{i*}, and y > g(x). So y is in B_{i_x} - z_x. So (x,i_x,z_x,E_x) is suitable for almost all x in B_d. QED

**2.4 Step a.** The space on a = {p_0,p_1,...} is given; all tasks of stages d <= a are active at a.
*If a is a finite union of sets U(p,n)*, let a be isolated. A task then has suitable tuples with E empty for infinitely many x; they serve for ever.
*Otherwise* list all triples (task,c,k), each infinitely often. Before turn s there are disjoint compact open pieces K_0,...,K_{s-1} and a finite reserved set R. Let c_s be a code covering c, the pieces, U(p_j,0) for j < s, and U(r,0) for r in R.
(i) Take a suitable (x,i,z,E), x >= k, E missing c_s. Let K_s be a compact open set containing E and disjoint from Cov(c_s).
(ii) Take a suitable (x',i',z',E'), x' >= k, E' missing c_s and K_s. Add E' to R.
U(a,n) = {a} u the union of the K_s, s >= n. Each U(p_j,0) meets only finitely many pieces, so the space on a+1 is Hausdorff and zero-dimensional and each U(a,n) is compact, open and contained in a+1.
*Conclusion for a:* by (i), for each task and n infinitely many x have a suitable tuple with E near (a,n).
*Activity at a+1:* a code below a+1 is contained in c u {(a,0)}, up to larger sets, with c below a. E' from a turn with c misses c, the earlier pieces, and all later ones, as these miss U(r,0) for r in R; and a is not in E'. *Limits:* a code below a limit is a code below an earlier stage.

**2.5** So for a right guess d the model N = M_d is good, for all a >= d. T is a dense system by "F+ implies full". The tuples in the conclusion are in Z n M_d, so in N. QED

## 3. One step
"Q keeps good": for N good, p in N, there is an (N,Q)-generic q <= p forcing "N[G] is good". We replace a name Z by "Z if this is wide, otherwise everything"; so Z is always forced to be wide.
**Countably many requirements suffice.** A requirement is (Z,k,(a,n)) with a name Z in N. By `IsDenseSystemIn.exists_list` (LEAN) there are countably many (x_j,m_j), x_j >= delta, and beta such that each U(a,n), a > beta, contains some U(x_j,m_j). Add all pairs (a,n) with delta <= a <= beta. This inclusion is absolute, so the list also serves for V[G].

**3.1 Posets which meet dense sets: CORRECT.** For r in N the set Z_r of the tuples which some s <= r forces into Z is in N and wide. As N is good there are x >= k in B_delta and (x,i,z,E) in Z_r n N, E near (a,n), B_delta - (x+1) in B_i - z, and by elementarity s <= r in N forcing it into Z. So these s are dense in the part of Q in N. Add the dense sets of N itself; then q is also N-generic.

**3.2 codePoset: CORRECT.** Let p in N be a condition, F finite, p free on F, l < delta. Z' = the set of (m,i,z,E) for which, for each w in m+1, there is r_w <= p, free on F and on B_i - z, defined almost everywhere on A_l, with the values of w at the points of (m+1) \ F where p is free, such that for each v : F -> 2 the condition r_w u v forces some (m,i',z',E') into Z with E' in E and B_i - z in B_{i'} - z'.
*Z' is wide* (it contains tuples for all m; those with F not in m+1 cause no trouble). Given m and c, treat the finitely many w one by one. Give p the values w, and the right values on almost all of A_l \ F; the result is a condition free on F, since it is still free on almost all of some B_i with i > l. Then for each v in turn extend r u v to force a tuple with first coordinate m and finite set missing c into Z, and take the values on F away again. At the end r_w is free on almost all of some row. Let i be above these finitely many rows and all i', E the union of the finitely many E', z large. E misses c.
Z' is in N. As N is good there are x >= k, x > max F, x in B_delta, with (x,i,z,E) in Z' n N, E near (a,n), B_delta - (x+1) in B_i - z. By elementarity r_w and the finitely many tuples can be taken in N, for all w in x+1 (these are in N). Let t be any subset of omega, w = t n (x+1). On B_delta, r_w has values which p does not have only at points <= x, because it is free on B_i - z, and there it follows t. This is the conclusion of `Setting.exists_step` with m = x+1, one m for all t. And B_delta - (x+1) is in B_{i'} - z'. So q forces (x,i',z',E') in Z, in N, E' near (a,n), as wanted.
The final fusion has a row j >= delta which may be different from delta, chosen after the bounds x. It only uses that the bound is uniform in t and that the row j has gaps longer than the bounds. So nothing changes. Since conditions defined on F are dense, "every extension of r defined on F forces the requirement" is enough.

**3.3 What Lean must change.** `Meets` asks for a set D in N, D contained in the requirement, which decides below all (m,w). Here D depends on x and is not a set of N with a value for *all* m. So `exists_step` cannot be quoted, and `exists_next` (private) must be cut in two: first "the conclusion of `exists_step`" as a hypothesis on (N,p,F,n,l), then the rest. `exists_bound`, `exists_run`, `fusion` then take this hypothesis in place of `Meets`; `limit_mem` is unchanged. The old case (dense sets D in N) gives the hypothesis by `exists_step`. I read these proofs; they use `Meets` only through `exists_step`.

## 4. Limits (PROVED HERE)
All iterands proper, keep good, and P_beta is the countable support iteration. **Claim.** Let N be good and contain the iteration, alpha < beta in N. Let q be (N,P_alpha)-generic and force that N[G_alpha] is good, and let p be a P_alpha-name, forced by q to be in P_beta n N with p|alpha in G_alpha. Then there is q' in P_beta, q'|alpha = q, which is (N,P_beta)-generic, forces N[G_beta] to be good, and p in G_beta.
Induction on beta. *Successor:* go to the predecessor, then use section 3 in V[G_gamma] for N[G_gamma].
*Limit:* let beta_n increase to sup(N n beta), beta_0 = alpha, all in N. List the requirements (Z,k,(a,j)) for P_beta-names Z in N and the dense sets of P_beta in N. Build q_n and names p_n: q_n is as in the claim for beta_n, q_{n+1}|beta_n = q_n, q_n forces p_n in P_beta n N, p_n|beta_n in G, p_{n+1} <= p_n. In V[G_{beta_n}] with q_n in G, let the n-th requirement be (Z,k,(a,j)). Let
W = {tuples u : some r <= p_n in P_beta has r|beta_n in G and forces u into Z}.
W is in N[G_{beta_n}]. It is wide: given m and c, below each r <= p_n with r|beta_n in G there is one which decides a tuple with first coordinate m and set missing c, and by genericity one of these has its restriction in G. As N[G_{beta_n}] is good, there is a tuple u in W n N[G_{beta_n}], suitable, with x >= k and E near (a,j). u is an ordinal tuple with a finite set, so u is in N by genericity of q_n. By elementarity r is in N[G_{beta_n}] n P_beta = N. Put p_{n+1} = r. Dense sets are treated in the same way. Then use the claim for beta_n < beta_{n+1} and p_{n+1}|beta_{n+1}.
q' = the union of the q_n. For n <= m we have p_m|beta_m <= p_n|beta_m, forced into G by q_m; the support of p_n in N is contained in sup(N n beta); so q' forces p_n in G_beta. All requirements are met. QED
The tower B stays a tower in all V[G_gamma], since the only clause which speaks of all functions is kept by bounding posets (all iterands here are bounding).
**End of length omega2:** a parameter of V[G] has a name in some good N with p in N (2.5). So F+ holds in V[G].

## 5. The transfer lemma, and treePoset (PROVED HERE)
**Lemma.** *Let Q be proper and add no countable sequences of members of V. If T is full in V[G], then for each good N with Q in N each (N,Q)-generic condition forces that N[G] is good. So Q keeps good.*
Proof. Let Z in N[G] be wide in V[G]. In V[G] all unbounded families have limits (`IsFullIn.hasLimits`, LEAN, no smallness is needed). *There is a countable wide Z_0 in Z.* Let K be countable elementary with Z, T in K. Let m, c be given. Y_m = {(i,z,E) : (m,i,z,E) in Z}; its sets E form an unbounded family, so by reflection each (a,n) with a not in K has such an E near it with (i,z,E) in K. As Cov(c) is countable and closed, choose such an a not in Cov(c) and n with U(a,n) disjoint from Cov(c). So E misses c, and Z_0 = Z n K is wide.
By elementarity there is such a Z_0 in N[G]. It is countable, so it is in V, and N[G] n V = N by genericity. So Z_0 is in N, and it is wide in V, since the codes are the same. N is good, so it has the required tuples in Z_0 n N, which is in Z n N[G]. delta, B, T and nearness are absolute. QED

**treePoset.** `isFullIn_treePoset` (LEAN; I read the statement: for each countable transitive M, T a dense system full in M; no further hypothesis, in particular not CH) and `totallyProper_treePoset` (LEAN) give the two hypotheses. So treePoset keeps good. No analogue of `Tree.lean` for graded families is needed.
The lemma applies to every totally proper poset which keeps full systems.

**In Lean** the hypothesis "keeps good" for treePoset then needs only the lemma, a short proof from `reflect_family` and `hasLimits`.

## 6. Forcing with a Souslin tree does not keep full systems in general
**Theorem (PROVED HERE).** *Diamond implies that there are a Souslin tree S and a dense system T with F+ such that T is not full after forcing with S.*

Idea: nodes of S are points, each point avoids the branch below it, and so the generic branch has late points which are not limits of it.

**6.1 What has to be built.** S is a normal tree with infinite splitting, whose nodes are ordinals, larger nodes above smaller ones, with
(a) for each node s the set pred(s) is contained in Cov(c_s) for some code c_s below s, and U(s,0) is disjoint from Cov(c_s).
*Then T is not full in V[b]*, b the generic branch: let Y = {{s} : s in b, s of even level}. b is uncountable and each Cov(c) is countable, so Y is unbounded, and its members have one element. If a in b has odd level, then U(a,0) is contained in a+1 and so U(a,0) n b is contained in pred(a) u {a}; it is {a} by (a), and a has odd level. So no member of Y is near (a,0), for uncountably many a.

**6.2 Construction.** Recursion on the level mu; X_mu is the space of all points made before level mu, an ordinal. For mu in a club X_mu = mu. We keep the invariant of section 2 (all tasks stay active; new tasks from the diamond enter at the ordinals mu = X_mu), and
(b) cl(pred(s)), for a node s, contains no node outside pred(s), and besides nodes only points o(t) for initial segments pred(t) of limit length, t <= s.
*Successor levels:* a new node s above s^- has c_s = c_{s^-} u {(s^-,0)}. Make s as in 2.4, with all pieces disjoint from Cov(c_s). This is possible, since codes c may be enlarged by c_s. (b) holds: a compact set made before s does not contain s, and pred(s) = pred(s^-) u {s^-}.
*Limit level mu.* Let M be a countable elementary submodel which contains everything made so far, the tasks and the diamond set for S at mu. Let (b_k) be a sequence of cofinal branches through S below mu, mutually generic over M for the poset S below mu, with each node in some b_k. First points o_0, o_1, ... are made, then nodes a_0, a_1, ... of level mu, with pred(a_k) = b_k, and o_k = o(a_k).
Genericity makes S Souslin as usual: a maximal antichain guessed at mu is met by all b_k.

**6.3 Closure of the branches.** Let e be a point of X_mu. U(e,0) is contained in e+1, so it meets b_k only in nodes of levels below some nu < mu. So b_k beyond nu is disjoint from U(e,0), and e is in cl(b_k) only if e is in cl(pred(t)) for a t in b_k. By (b), for a node e this means e in b_k, and for e = o(t') it means that t' is in b_k or that t' is on the same level as a t in b_k with pred(t) = pred(t'), which by normality at limit levels is t' itself.
**(c)** *For t in S below mu and a finite set E in X_mu which misses Cov(c_t) and t, there is t' > t, t' of any large level, such that E n cl(b_k) is empty whenever t' is in b_k.* By the above only finitely many nodes above t have to be avoided. Take a successor u of t which is not below or equal to any of them, and t' above u of level above those of E.

**6.4 Activity off the branches.** **(H_0)** *For each task, each code c in X_mu, and k, infinitely many x have a suitable tuple with E missing c and disjoint from cl(b_0),...,cl(b_k).* Given t_0,...,t_k and k', by activity there is a suitable tuple, x >= k', with E missing c, the c_{t_j} and the t_j. Apply (c) to each t_j. This is a dense set in M; the b_j are mutually generic. QED

**6.5 The points o_l.** Suppose o_0,...,o_{l-1} are made and
**(H_l)** *for each task, c in X_mu, k >= l and k' there is a suitable tuple with x >= k', E missing c, contained in X_mu, disjoint from U(o_j,0) for j < l and from cl(b_j) for l <= j <= k.*
Let s_0 < s_1 < ... be of successor levels and cofinal in b_l, C_i = the closure of the segment [s_i,s_{i+1}) of b_l; it is compact, being contained in Cov(c_s) for s = s_{i+1}. Its points are nodes of b_l and points o(t), t in b_l. For j other than l, the closure of b_j \ b_l is disjoint from C_i: b_j has no node of C_i outside b_l; and a point o(t) with t in b_l is a limit only of nodes below t in level, which are in b_l if they are in b_j and t is in b_j, while if t is not in b_j, then o(t) is not in cl(b_j) by (b).
In turn i:
* K_i is a compact open subset of X_mu which contains C_i minus the earlier pieces, and is disjoint from: the earlier pieces; the reserved set; the closure of b_j \ b_l for j < i; and U(p,n) for the first i points p of X_mu u {o_0,...,o_{l-1}}, whenever this set (with n fixed for p, so that U(p,n) is disjoint from b_l from some level on) does not meet [s_i,...) in b_l. It exists: C_i lies in levels below some nu; K_i can be taken in finitely many sets U(e,0), which meet b_j in a set with compact closure. For p = o_j, j < l, such an n exists, because o_j is not in cl(b_l), see below.
* Then, for the i-th triple (task,c,k), k >= l: by (H_l) take a suitable E, missing c, the pieces so far, the U(p,n) above for the first i points, and cl(b_j), l <= j <= max(k,i). Put a compact open neighbourhood of E, disjoint from all these sets, as a further piece. For cl(b_j) this is possible because E is in X_mu and cl(b_j) is closed in X_mu.
* Take a second such E' and reserve it.
U(o_l,n) = {o_l} u all pieces from turn n on.
*Check.* (1) The pieces are locally finite at all earlier points, so o_l is a good point. (2) E is near (o_l,n) for infinitely many x, for each task. (3) E' misses U(o_l,0): later K_i avoid the reserved set, which is possible as E' is disjoint from C_i, being disjoint from cl(b_l). So (H_{l+1}). (4) o_l is not in cl(b_j) for j other than l: from some turn on, all pieces are disjoint from the closure of b_j \ b_l; and b_j n b_l is an initial segment, bounded in b_l, with compact closure, so met by finitely many pieces. (5) b_l is contained in Cov(c) for c = a code of an initial segment together with (o_l,0): the C_i are covered by the pieces.
After all o_l the invariant holds for all codes in X_mu u {o_l : l}, by (H_l) for large l.
**6.6 The nodes a_k** are made as in 2.4, one after the other, with all pieces disjoint from Cov(c_{a_k}), c_{a_k} from (5). This gives (a). (b): a_k is made after all o_l, so it is not in the compact sets Cov(c_{a_j}), which contain cl(b_j); and by (4) the only new point in cl(b_l) is o_l. QED

**Consequence.** Rows without Souslin trees cannot be treated by "each Souslin tree keeps full systems", nor by "keeps good": F+ in the extension would imply fullness. I do not claim that every full system is destroyed by some Souslin tree; for a T chosen for one given iteration this was not decided. It is not needed:

**Repair.** At the stages without a task use `treePoset` instead of `treeStage`. It keeps good (section 5) and adds an uncountable antichain to each Souslin tree. What the backdrop needs from it: `isPicIn_treePoset`, `supplies_treePoset_givesBounding`, `totallyProper_treePoset` (so slalom property), `supplies_treePoset_preservesLines` for the rows with partitions, `destroysSouslinTrees` (LEAN, statements read, no proofs). **Not found, to be checked:** the field `small` of `IsBackdrop` for treePoset. `mixData_small` uses that conditions are sets of finite binary sequences. Conditions of treePoset are pairs of countable sets of nodes and of promises, so hereditarily of size at most aleph1, and 2^aleph1 = aleph2 at all stages before the end; I expect the field to hold after a change of the proof (GUESS). Also the bookkeeping proof `no_souslinTree` is replaced by the argument used for `souslinFree` (GUESS that it applies to the mixed iteration without change).

## 7. Wide trees keep good (PROVED HERE)
Wide.lean notes that wide trees are only Reflecting, so 3.1 does not apply. Let S in N be a wide tree with 2k-splitting above level m_0, Z a name in N. Put(m,i,z,E) = the set of conditions which force some (m,i',z',E') into Z with E' in E and B_i - z in B_{i'} - z'. Z' = {(m,i,z,E) : some U, h satisfy `Reduced` (Put(m,i,z,E)) S m_0 k U h}.
*Z' is wide:* given m, c, the conditions which force some tuple with first coordinate m and set missing c into Z are open and dense. As in `unbdd_putRed` this gives U, h, and for each of the finitely many nodes t of U of level h a tuple forced by the part of U at t. Let E be the union, i the supremum, z large.
Z' is in N. As N is good, for a >= delta, n, k' there are x >= k' in B_delta and (x,i,z,E) in Z' n N suitable and near (a,n); U, h and the finitely many tuples can be taken in N. So each condition of N has a reduction U in N such that U forces: one of finitely many suitable tuples of N, near (a,n), is in Z. This is the hypothesis of the fusion used in `isFullIn_of_wide`. Mix the dense sets of N in. QED

## 8. What remains before a row is claimed
1. All iterands of the row must be of one of the kinds: codePoset (3.2), meets dense sets (thinPoset and the one-point poset are finitely decisive, LEAN: `thinPoset_finitelyDecisive`, `onePoset_finitelyDecisive`), treePoset (5), wide trees (7). I checked this for `exists_qSet_noPartition` and `exists_qSet_noPartition_uniformity`: the tasks are codePoset and thinPoset (`mixPoset`). In `exists_qSet_partition` (`PartitionQSet.withCodes`) the iterands are codePoset and, without Souslin trees, `treeStage`, to be replaced. Other Q-set rows (creature forcing, `CreatureQSets.lean`, and others) were not looked at.
2. The ground models of the rows need diamond and their own tower (`exists_setting`, `exists_lines`); section 2 takes any tower.
3. Suggested order in Lean: definition of good; section 2; lemma of section 5; section 3 (with the cut of `exists_next`); limits; section 7.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
