# Check of section 1 of `property-B-lean-plan.md` (the poset proves FP directly)

Independent reading on paper on 2026-12-23. Nothing was compiled. "PROVED HERE" = my proof, no second reader. Notation of the plan. X << Y: R(Y^c,X); y << W: F << W for some F in the ultrafilter y. T is the Souslin tree, U generic for Q, V1 = V[U].

## Result
The theorem of section 1 is **CORRECT AFTER REPAIR**. Two statements are false as written, (H') and Lemma 4', both for the same reason: they speak of all ultrafilters of V1, and U itself is one. They are true for ultrafilters which are members of V, and nothing else is used.

| step | verdict |
|---|---|
| 1.0 Lemma 3' | CORRECT, with the proviso that the empty set is in some I_k |
| 1.1 (H') | **FALSE** as stated; CORRECT AFTER REPAIR (H'') |
| 1.2 Lemma 4' | **FALSE** as stated; CORRECT AFTER REPAIR (4'') |
| 1.2 (1), (2) | CORRECT |
| 1.3 good O' in a limit z | CORRECT AFTER REPAIR (one clause: take D in V) |
| 1.3 start, (i) | CORRECT |
| 1.3 (ii) | CORRECT AFTER REPAIR (use 4'' and z in V) |
| 1.3 end, length, free sequence | CORRECT |
| 1.4 | CORRECT, one word to change |

## 1. Search for a model in which the conclusion fails
* The compact space K_T of 4.2 of file 4, to which no proper poset keeping T adds a free sequence: it is perfectly normal, so all its sequences have convergent subsequences, and the relation of a sequence in it is not splitting. No conflict.
* Under CH, or h = aleph1, the theorem claims nothing. I found no model with h > aleph1 in which the conclusion is known to fail.
* For Lemma 4' the search succeeds inside V1; see 3.

## 2. Lemma 3': CORRECT
If all I_k are empty then every set is positive and the conclusion cannot hold. So the empty set must be in some I_k. In both applications it is. Then positive sets are nonempty.
The recursion, step a, with the good pairs (O_{s,t},K') for s < t finite in a:
* K' << O' << O_{s,t} exists by interpolation. O' contains K' up to the far relation, so it is positive.
* If no pair (O',·) of this countable list serves for V_a, then O' \ V_a is positive. From R(O_{s,t}^c,O') and R(V'_a,V_a^c) we get R((O_{s,t} \ V'_a)^c, O' \ V_a) by `union` and `mono`. So O_{s, t+a} has a good partner.
* O_{s+a, empty} = W n (the F'_v, v in s+a) has the partner O' n (the F_v, v in s+a), which is in p and so positive.
* For s+a with t nonempty nothing is needed, as s < t.
Limits need nothing. At the end every finite O_{s,t} is positive, so nonempty, and (V'_a^c, F'_a) has the finite intersection property required, with R between the two members of each pair. This is a free sequence of length omega1.
The lemma is applied in V1 only, where R has no free sequence because Q adds no functions on omega1. In V1[h_T] this may fail; the plan does not use it there.

## 3. (H') and Lemma 4' are FALSE as stated (PROVED HERE)
U is an ultrafilter on omega in V1, because Q adds no reals.

**(H').** Let Y = {U}. It is large. The only nonempty countable subset is c = {U}. Let b in U. By density some b' in U, b' in b, is of the form b n B with R(A,B), and A' = b n A infinite. To contradict (H') we need a infinite in b and A* in U with R(A*,a): take A* = b n B, a = b n A, by symmetry of R. So no b works. The empty c does not work either, as R(empty,a) holds for all a.

**Lemma 4'.** By Lemma 1 (a) and one interpolation, each y in K_0 has a set W with y << W and R(W,b) for some b in U. Then W is not in U. Let f(y) = W. The domain is K_0, which is large, so f is a promise. Take z = U. It contains every b in U. If U << f(y), then f(y) is in U; contradiction. So {y : z << f(y)} is empty, for every b. Hence no b works.

**Where the proof breaks.** In the recursion of Lemma 2 of plan 0 one puts b_x = a, where only R(A,a) is known. If y_v is decided to be an ultrafilter *of V*, the statement "A is in y_v" is absolute and survives passing to the condition a. If y_v is a name for an ultrafilter of V1, the condition which decided "A in y_v" is lost when b_x = a is chosen, since a need not be below it.

## 4. The repair (PROVED HERE)
**(H'')** *Let Y be a T-name in V1 for a set of ultrafilters which are members of V. There is b in U such that for each h_T: if b is in some y in Y, then there is a countable c in V1, contained in Y, such that no infinite a in b and A in all y in c have R(A,a).*

Proof. *One set Y in V1.* Say that b in Q *settles* a Q-name Y if b forces "b is in no y in Y", or for some countable c in V, b forces c to be a subset of Y and there are no infinite a in b and A in all y in c with R(A,a). (Q adds no countable sets of members of V, so c may be taken in V.) Claim: the b which settle Y are dense. Suppose none below b* does. Construct in V, for x < omega1, conditions b_x, ultrafilters y_x in V and sets A_x:
at x let b^- be below b* and all b_v', v < x. Let c_x = {y_v : v < x}, already forced by b^- into Y. As b^- forces c_x to be a subset of Y and does not settle Y, some infinite a in b^- and some A in all y_v, v < x, have R(A,a). These are statements about members of V. Put A_x = A, b_x = a. As b_x does not settle Y, it does not force "b_x is in no y in Y". So some b_x' below b_x and some y_x in V have: b_x' forces y_x in Y, and b_x is in y_x.
For v < x: A_x is in y_v. For v > x we need b_x in y_v: b_v is in y_v and b_v is almost contained in b_x' and so in b_x, and y_v is nonprincipal. For v = x it holds by choice. So y_x contains b_v for v <= x and A_v for v > x, and R(A_x,b_x). This is a free sequence of length omega1 in V. Contradiction.
*Closure.* If b settles Y and b1 is an infinite almost subset of b, then b1 settles Y: if b1 is in y then b is in y; and a in b1 is almost contained in b, so a n b is infinite and R(A, a n b) by `mono`.
*Names.* For a node e let Y[e] = {y : e forces y in Y}. The set D_e of the b which settle Y[e] is dense and closed under infinite almost subsets. As h > aleph1 and T has aleph1 nodes, U contains one b in all D_e. If b is in y in Y in V1[h_T], some e in h_T forces this y into Y. So b is in a member of Y[e], and the countable c for e is a subset of Y[e], hence of Y. QED

**Lemma 4''.** *For each promise f there is b in U such that for all h_T and each ultrafilter z in V with b in z the set {y in dom f : z << f(y)} is large.*

Proof. Let Y be the name for the set of the z in V, z an ultrafilter, for which {y in dom f : z << f(y)} is small. Take b from (H''). Suppose b is in z in Y, and take c. Let y be in dom f with b in y; these y form a large set, as dom f is large and U is a filter (given b' in U take y in dom f containing b n b'). There is F in y with R(f(y)^c,F); take C with R(f(y)^c,C) and R(C^c,F). If C^c were in all z' in c, then A = C^c and a = F n b, which is infinite as both are in y, would contradict the choice of c. So C is in some z' in c, and then z' << f(y). So a large set is the union of the countably many sets {y : z' << f(y)}, z' in c, which are small as c is in Y. But a countable union of small sets is small: if b_i in U is in no member of the i-th set, U contains a b almost contained in all b_i (the sequence is in V1, as T adds no countable sequences and Q is countably closed), and b is in no member of the union. Contradiction. QED

**For Lean:** state 4'' for "z an ultrafilter which is a member of the ground model V". Do not state it for the ultrafilters of V1.

**The use in 1.3.** There z is a limit of points y_k in C_k along an ultrafilter D on omega. The sequence (y_k) consists of members of K_0, so it is in V, because Q adds no countable sequences of members of V. Choose **D in V**. Then z = {A : {k : A in y_k} in D} is in V. This choice must be written into the proof: with D = U one can get bad points. Every other use of Lemma 4' is for points of K_0, which are in V. Section 5.1 of file 4 uses points of a compact space of V and is not affected.

## 5. Steps (1) and (2): CORRECT
(1) The set H of bad y, with W = f(y) a counterexample, is defined in V1[h_T]. If no b works, H is large. Choose f with values W in V1. Off the condition which forces this, f(y) = omega is allowed as R(empty,omega). By 4'' and Lemma 1 (a), (s_p,W_p,b_p,Phi_p + f) is a condition: nothing is required of a promise when it is added. Extend it into D by q; Y(f,q,p) is large and so not empty, and for y in it W = f(y) is in all new points. Contradiction.
(2) Choose b_{i+1} from (1) as a subset of b_i, and not only an almost subset, below b_p; then R(W_p,b_i) holds by `mono`, and p_i = (s_p,W_p,b_i,Phi_p) is a condition with p_i <= p. Lemma 3' is used at y with I_i = {K : K n b_i finite}; the hypothesis "y disjoint from all I_i" holds as b is in y and almost contained in b_i. With W = O' = omega the hypothesis R(W^c,O') is R(empty,omega). This is in `Setting.far_empty`; it also follows from splitting, `between`, `mono`, `union`.
For the pair (O_j,O_j') the sets O_j' n b_i are infinite and decreasing in i, so they have a pseudointersection, and w_j contains it and all O_j', b_i. As O_j' is in w_j and R(O_j^c,O_j'), we get w_j << O_j. (1) for p_i and w_j gives q_{ij}, since b_{i+1} is in w_j. If y << W then (O_j \ W) n b_i is finite for some i, j. The new points of q_{ij} are nonprincipal and contain O_j and b_i, so they contain W. A_y is countable. Correct.

## 6. Section 1.3
**Good O' and limits: CORRECT** with D in V. O' positive for I_k says that some y_k in C_k contains O'. C_k decreases, so I_k increases. The empty set is in all I_k. z contains O' and each c_m, as c_m contains c_k mod finite for k >= m. If K is in I_m, then K is in no y_k with k >= m, so K is not in z.

**Start: CORRECT.** Below a condition b_0 which decides U n N, (c_k), and is almost contained in all c_k, fix y_k in C_k and z in V. Take R(A,B), A, B in b_0 infinite, and by `between` C with R(A,C), R(C^c,B). If C^c is in z: interpolate R(C^c,B) once more, by D with R(C^c,D) and R(D^c,B); W_0 = D^c, b_* = B. Then R(W_0^c,C^c), so z << W_0, and R(W_0,b_*). If C is in z: do the same with R(C,A). So the set of such b_* is dense below b_0. By elementarity W_0, b_* may be taken in N^+.

**(i): CORRECT.** Let O_n' be positive and c_k almost contained in b. Some y in C_k contains O_n'; it is in N; y << O_n; b is in y. N[h_T] n V1 = N, because a node of level N n omega1 is N-generic for the ccc tree, and A_y in N[h_T] is a countable set of members of V1. So q in A_y is in N. The point y has y << O_n although O_n is not in N; (2) is stated for all W, and this is what is needed.

**(ii): CORRECT AFTER REPAIR.** p_n and f' are in N, so b from 4'' is in U n N. z in V contains O_n' and b. So {y in dom f' : z << f'(y)} is large in V1[h_T]. For each such y, Lemma 3' in V1 at z, with W = O_n and O' = O_n', gives a pair (O,O') from one countable list and k with O \ f'(y) in I_k. Countably many (pair,k), so one serves for a large set; the list is in N^+ by elementarity, and the node e' of level N^+ n omega1 decides the choice. The new pair is good and O is contained in O_n. Take b_{p_n} below c_k, which is in N. All later points are in K_0 n N, contain c_k and contain O. So they are in C_k, contain O, and O \ f'(y) in I_k means that it is in none of them. So they contain f'(y). Thus Y(f,r,p_m) contains a large set, for every h_T through e'. All countably many e' are treated.
One must keep the book so that each f in each Phi_{p_m} is treated for each e'. This is a countable list.

**End: CORRECT.** R(W_{p_0} u W_0, b_r) by `union` and `mono`; W_{p_0} u W_0 is in all points: the old ones contain W_{p_0}, the new ones O_n, a subset of W_0. All D in N for P x T are met for all nodes of level N n omega1. So r is a lower bound of an N-generic sequence for each branch; P is totally proper and T stays Souslin.

**Length and free sequence: CORRECT.** To add a point below p: let b be almost contained in b_p and in the b's of 4'' for the countably many f in Phi_p; take y in K_0 with b in y, and by Lemma 1 (a) W_1 in y and b_1 in U with R(W_1,b_1). W_q = W_p u W_1, b_q in b n b_1. y is in V, and for f in Phi_p the set {y' : y << f(y')} is large, so {y' : f(y') in y} is. Unions at limits come from total properness. The B_x, A_x are as in plan 0.

**The order** is transitive: for f in Phi_p and s <= q <= p, Y(f,s,p) = Y(f restricted to Y(f,q,p), s, q). |P| <= 2^c is correct.

## 7. Section 1.4
SA iff FP is as stated. "Compactification of omega" should read "compact space with a map of omega onto a dense set": the points of omega need be neither different nor isolated in it.

## 8. What Lean should change
1. `exists_family` with countably many I_k, closed under subsets, one of them containing the empty set. (A form for one family J is now in `Wip/FarRelationRows/Families.lean`; I read the statement only.)
2. (H'') and 4'' with ultrafilters of the ground model.
3. The limit z along an ultrafilter of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
