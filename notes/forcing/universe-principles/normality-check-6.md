# Referee report on Theorem 1 of `normality-3.md` (Hp, not F, no uncountable Q-set)

Reader: a worker who had no part in writing `normality-3.md` ("N3"). Read: `BRIEF.md`, `normality.md` ("N1"), `normality-2.md` ("N2"), N3, and the Lean definitions of `IsPicIn`, `IsoPair`, `AllPic`. Nothing was run in Lean.

**Verdict: CORRECT AFTER REPAIR.** The statement of Theorem 1, (a) and (b), stands. **Its proof of Hp does not**: it cites N2, Theorem 5, which is false as stated. Section 7 gives a different proof that UC fails, for the iterations of N3, both (a) and (b), with one countable model in place of an isomorphic pair. It has had no second reader.
The rest (the system, Lemmas 2 to 6, not F, no uncountable Q-set) is correct; six places need a sentence more than the text has, supplied below. Used without a new check: N2, Theorem 4 (i) (~Hp => UC), whose proof I read, and what N1, Theorem 11, takes from the library for the thirteen other values.

*Correction of my first version.* It accepted Theorem 5 of N2 ("I saw no error"). That was wrong; the coordinator pointed out the error.

## 1. The system and Lemma 2
* *System.* z(e,i) lies in N(e,j) iff j <= i, in N(h_e(i),j) iff j <= f_e(i), and in no other set. So tips a < b share at most one point, z(b,i) with h_b(i) = a, and only for j <= f_b(i) on the side of a. For the pair (e,h_e(i)) the sets meet iff i >= p(e) and f_e(i) >= p(h_e(i)). This gives the two reformulations. In "separated" one passes from p to p' >= p with p'(e) beyond the finitely many bad i. Both properties survive an increase of p, so this can be done at all e at once.
* *(i)* Correct, for ladders cofinal in e. The ladders of Lemma 4 are cofinal by construction.
* *(ii)* Correct. After the points of ran h_e below b have been passed, the dense set is met inside N, so no point of the ladder in [b,e) is passed in that step.
* *(iii)* Correct, and more is true. The proof does not use that h fixes the system: h fixes conditions of Q_A, which are hereditarily countable, and the common lower bound is a condition because of the true system at e. **So U satisfies the Lean predicate `IsPicIn` literally**, which has no parameter except the poset. This matters, since the theorems of the library are stated for that predicate.
* *(iv), (v)* Correct. In (v) the coordinates of U at stage g have to be named by names in M for the k-th element of the support of p_n(g); two names may denote the same coordinate, which does no harm. Lengthening one coordinate does not affect others.

## 2. Lemma 4 (the diamond construction)
* *The models K_e.* Let theta, x and a club of [H(theta)]^omega be given. Take a continuous elementary chain (M_a : a < omega1) through the club with x in M_0, M_a in M_{a+1}, and union N. Code (N,in) by a relation R on omega1. For club many a the coding maps a onto M_a and M_a n omega1 = a. Diamond guesses R restricted to a at stationarily many of these a, and the collapse of the guess is the collapse of M_a. So a single sequence (K_e) serves all theta, x and clubs.
* *Restriction.* The collapse sends B, p, g in M to B(s) n e, p|, g| on finite sequences from e x omega. All sigma_i are such sequences.
* *Recursion.* h_e(i) and f_e(i) depend on sigma_i and K_e only. If e is in B(sigma_i), then B(sigma_i) is in M and is uncountable, since otherwise it would be a subset of e; so its trace on e is unbounded and h_e(i) is chosen in it. f_e(i) = p(sigma_i,h_e(i)) gives the second requirement with equality. The third holds because a triple treated at step i belongs to "the triples listed before" at step i+1. Its bound g(sigma_{i+1}) is below e.
* So for almost all of the infinitely many i at which (B,p,g) is listed all three requirements hold. **Lemma 4 is correct.** Lemma 3 is the case B = omega1, p(s,b) = p(b), g = 0.

## 3. Lemma 5 (limits)
The induction is the usual one for proper forcing. The points to check:
* B*, p*, g*, r(.,.), r'(.) are defined in V[G_{g_n}] from r_n, G_{g_n} and names in M, so they can be chosen in M[G_{g_n}]. The value e in B*(sigma_i) is computed in V[G_{g_n}], and it is not required that the witness be in M. This is right, because B* itself is in M[G_{g_n}], and goodness is applied to it.
* r'(s') with r'(s')|g_n in the generic filter exists by density below r(s,b)|g_n.
* r'(sigma_{i+1}) is in M[G_{g_n}] n P_g, which is M n P_g because q_{g_n} is M-generic.
* If e is not in B*(sigma_i), no condition below r_n that agrees with G_{g_n} forces e in B(sigma_i). So r_n forces the negation over V[G_{g_n}]. Correct.
* The dichotomy reads: for each task and each n0 there is i >= n0 such that the requirements hold at i or e is not in B(sigma_i). If e is in B(sigma_i) from some point on, take n0 beyond it. This gives infinitely many good i.
* The final condition has support in the union of the supports of the q_{g_n}, which is countable. It is below each r_n since supp r_n is contained in M n g, so below sup(M n g).
**Lemma 5 is correct.**

## 4. Lemma 6
* *Add(omega1,1), Cohen, Sacks, Miller.* Correct. For Cohen forcing apply the argument to an arbitrary c1 <= c and n1. For Miller forcing the front at step n is infinite, so the fusion condition is not in M, but each restricted condition is; this is all that is used.
* *U.* The invariant that is needed should be stated: **at each step there is one i_0 such that the heights of all entered coordinates lie in (h_e(i_0 - 1), h_e(i_0)]**. It can be kept.
  - *Entering a coordinate.* Extend the new and the old coordinates, inside M and with high values at the finitely many points of the ladder that are passed, to one common height (Lemma 2 (i)). A finite part of (h_e,f_e) is in M.
  - *Case 1.* Take r'(s') with heights greater than b, where s' = s extended by (b,j). This is possible, by a further extension before entering D. The new heights lie in (h_e(i),h_e(i+1)], by the bound g*. For s = sigma_{i_0} let q_{n,s} = q_n, and for s whose first new term is below the present heights let q_{n,s} be arbitrary: such s do not occur among the sigma_i.
  - *Case 2.* The heights become h_e(i-1) + 1 <= h_e(i).
* The point of the lemma is right. In Case 1 the value at b = h_e(i) is out of control, since r(s,b) may already have passed b. But b was chosen in B*(sigma_i), all of whose members have the same colours as e in the entered coordinates. So nothing is required there. In Case 2, e itself satisfies the condition on colours and is above max(sigma_i). So e not in B*(sigma_i) says exactly that no r <= q_{n,sigma_i} forces e in B(sigma_i).
* B* uses the bits w_l, not e, so it is in M. For the task with B = omega1 and p, g = 0, Case 2 cannot occur, so D is entered.
* In the union, coordinate A_l has at almost all i a high value or a point h_e(i) with the colour of e. So it is a condition at e. At smaller limits this holds because the q_n are conditions.
**Lemma 6 is correct.** For U used at a stage g, the argument is run in V[G_g] with the good model M[G_g], and the system is in V. That is what "forced to keep goodness" requires.

## 5. The conclusion
* *F fails.* Every subset of omega1 is caught at an intermediate stage, and the generic function of Q_A at a later stage is total, by Lemma 2 (i), and normalises A. Lemma 4, applied to theta and x = (P,p,r), then Lemmas 5 and 6 with a = 0, and Lemma 3 show that no p separates. The passage from the system to a normal first countable T1 space is in N1, section 2; I checked it.
* *Hp.* The text uses N2, Theorem 5. **This step fails; the repair is section 7.**
* *(a)* No countable sequences are added, so CH holds, and the ground Souslin tree survives (Lemma 2 (iv), (v)). Under CH an uncountable Q-set would give 2^aleph1 = 2^aleph0 = aleph1.
* *(b)* 2^aleph1 = aleph3 > c excludes uncountable Q-sets. The other values rest on the four facts about iterands used in N1, Theorem 11. Total properness is Lemma 2 (ii), `IsPicIn` is Lemma 2 (iii) as sharpened above, and U is definable from a parameter of the ground model. For the plain rows N2, Lemma 2, and N1, Theorem D, are enough; I checked both.
* *A consistency check.* Under CH the space is normal, so by Taylor's theorem some stationary set B of tips is separated. If B, p are in a good M of height e in B, then B, taken as the constant function B in the definition of goodness, shows that p does not separate B. There is no contradiction: goodness concerns only stationarily many heights, depending on the parameters, and a generic B can avoid them.

## 6. Two remarks on other passages of N3 and N2
These do not affect Theorem 1.
1. N3, section 2, Q3 (ii), says that when almost all columns c_e(m,.) are bounded in e "F fails", because the columns give "countably many column codes". **This is a gap.** A column is a real coded below some ordinal less than e, and different e may use uncountably many different columns with the same bound.
2. N2, log Q4, says "F refutes UC with countably many such sets Z at each code". The system built there is normalised only for tips in a club *that depends on A*, while F speaks of systems normalised at all tips. **This is a second gap.** For Q-sets and for U_w(E) nothing is lost, because uniformisation holds there at all tips. In `f-implies-hp.md` the gap is closed under an additional principle (LU), and is avoided in ZFC for some classes.

## 7. Hp in the models of Theorem 1: the error and a repair

### 7.1 The error
N2, Theorem 5, takes isomorphic N, N' and a condition q generic for both which forces h[G n N] = G n N'. The induction which gives such a q applies the isomorphism condition of one iterand to N[G], N'[G]. So it needs a stage g with h(g) = g, that is, a stage common to N and N'. The names r_x, r_y use the stages of N and N' from x and y on, which are not common. There the conclusion is in general impossible: if a Cohen real is added at a stage g of N with g < h(g), the Cohen real of stage h(g) is generic over a model containing that of stage g, so it is different from it.
*The theorem is false, not only its proof:* an uncountable Q-set gives UC (N2, Theorem 4 (iii)), and there are countable-support iterations with the isomorphism condition which make a fixed ground model set a Q-set (the coordinator's example; `Forcing/BoundedQSet`, where I saw `treeStage_isPicIn` and `IsBackdrop.allPic`, but did not trace the rest). Further iterands Add(omega1,1) change nothing in this.
The proof of N2, Theorem 5c, uses the same step. So N2, Corollary 6, loses its proof too. I did not try to repair it; section 7.3 says what would be needed. The chain condition (N1, Theorem 11a, (C1)) uses the isomorphism at common stages only, and is not affected.

### 7.2 Theorem R
**Theorem R (PROVED HERE, no second reader).** Let the system (h_e, f_e) be in V, and let P be a countable-support iteration of length omega2, with the aleph2-chain condition, whose iterands are U, Add(omega1,1) (cofinally often), and possibly Cohen, Sacks and Miller forcing. Then UC fails in V[G]. So Hp holds there, by N2, Theorem 4 (i).

*Reduction.* Data (E0,c,Z) for UC are coded by a subset of omega1, so they are in some V[G_g], g < omega2. The rest of the iteration has the same form over V[G_g], and E0 is stationary there. So let the data be in V. Let x be a stage with iterand Add(omega1,1), g_x : omega1 -> 2 its generic function, and A = {a in E0 : g_x(a) = 1}. Let p force that r and C are a function and a club as in UC for A.
Take a countable elementary N in H(theta) containing everything, with **e = N n omega1 in E0**. Let phi be the statement "r(c(e,m)) is in Z(e,m) for almost all m". As c(e,m) < e, phi is a statement about G n N. If q <= p is N-generic, then q forces e in C, and therefore: e in A iff phi. **It suffices to find such a q which decides phi, and forces e in A iff phi is false.**

*Proof of (a): no reals are added.* Let (p_n) be a descending sequence in N, p_0 = p, meeting all dense sets of P in N, built as in Lemma 2 (v): each coordinate of U, from the time it is chosen, is given high values at all points of the ladder h_e which are passed. The p_n decide all r(c(e,m)), so they decide phi.
Define q on N n omega2 by recursion, q(b) being a name for the union of the p_n(b), and at b = x add the value g_x(e) = 0 if phi was decided to be true, and 1 if not. By induction q|b is a condition below all p_n|b:
* at Add(omega1,1) the union is a countable function, with domain e by genericity, so the value at e is free;
* at U each coordinate of the union has height e, is a union of conditions, and is high at h_e(i) for almost all i. So it satisfies the requirement at e **for either colour of e**, and it does not matter how q|b has changed the sets named at later stages at the point e.
So q is a condition below all p_n, hence N-generic, and it has the property required. QED for (a). No isomorphism is used, except in the chain condition.

*Proof of (b).* Now G n N is not decided in V. The idea: it is a Borel function of the reals added at the stages in N; q can be chosen so that phi is decided for all possible values of these reals, while the value g_x(e) is still free.
Let I = N n omega2, and R the set of the stages in I at which a real c_b is added. For b in I or b = omega2 let u range over (omega^omega)^(R n b).

**Lemma R1 (guides).** There are functions, Borel in u, giving for b in I:
 - for b in R a set t_b(u), which is the set of branches of a Sacks or Miller tree, or a G_delta set comeagre in a nonempty basic open set, according to the iterand;
 - for b not in R a countable function (Add) or a countable family of countable functions (U), s_b(u);
 - a filter H_b(u) on P_b n N, also for b = omega2,
such that for each u which *obeys* t (that is, u(a) is in t_a(u|a) for all a in the domain of u): H_b(u) meets every dense subset of P_b in N; the H_b(u) cohere; p is in H_{omega2}(u); s_b(u) is the union of a sequence of conditions generic over N[H_b(u)] for the iterand at b; in the case of U each coordinate has height e and is high at h_e(i) for almost all i.
*Proof.* This is the proof that countable supports preserve properness, carried out with fixed enumerations. Let K be the transitive collapse of N, and read H_b(u) as a K-generic filter. One proves by induction on b: for a < b in N u {omega2}, given the functions up to a, and a name in N for a member p' of P_b n N with p'|a in H_a(u), the functions can be continued to b so that p' is in H_b(u) for all obeying u.
*Successor.* K[H_b(u)] is countable and has an enumeration Borel in u (by the names in N). For Add and U build the generic sequence as in Lemma 2 (ii), and for Sacks and Miller forcing the fusion of N3, Lemma 6, always taking the first suitable object in the enumeration. All branches of the fusion are generic over K[H_b(u)]. For Cohen forcing let t_b(u) be the set of reals in the given basic open set which are Cohen over K[H_b(u)].
*Limit.* Take (b_n) cofinal in N n b, and enumerate the dense sets of P_b in N. As usual choose names p_n, with p_{n+1} <= p_n in the n-th dense set and p_n|b_n in H_{b_n}(u), and continue the functions from b_n to b_{n+1} so that p_{n+1}|b_{n+1} is in H_{b_{n+1}}(u). Let H_b(u) be the set of p'' in P_b n N with p''|b_n in H_{b_n}(u) for all n. It contains all p_n, so it meets every dense set. Two members have a common lower bound in it, by the density of the set of conditions which are below both or are, at some stage below b, incompatible with one of them. QED

The statements of Lemma R1 on all obeying u are Pi^1_1 in a real parameter, so they hold in every extension.

**Lemma R2.** There are Borel functions t'_b, b in R, of the same kind, with t'_b(u) contained in t_b(u) for obeying u, such that phi has the same truth value for all u which obey t'. Here phi(u) is phi evaluated with H_{omega2}(u); it is a Borel property of u.
*Proof.* Let J be the countable-support iteration, along the countable well-ordered set R, in which the iterand at b is Sacks or Miller forcing below the tree with branch set t_b(u|b), or Cohen forcing below the basic open set of t_b(u|b), u the sequence of the earlier generic reals. The generic sequence obeys t; at Cohen stages this holds because t_b(u) is comeagre in the basic open set and coded in the current model. Let j in J decide phi(u) for the generic sequence u.
Take a countable elementary N* containing J, j, t and a code for phi. Apply Lemma R1 to J, j and N*. It gives t' such that each u obeying t' is the sequence of reals of a filter which is generic over the collapse K* of N* and contains j. So in K*[u] it is true that u obeys t and that phi(u) has the truth value decided by j. Both are Borel statements, so they are true. For the Cohen stages intersect with the basic open set given. QED

*End of the proof of (b).* Let i = 0 if phi(u) is true for the u obeying t', and i = 1 if it is false. Define q in P with support I by recursion, in V[G_b], with u = (c_a : a in R n b):
 q(b) = the condition with branch set t'_b(u) for Sacks and Miller stages, the basic open set of t'_b(u) for Cohen stages, s_b(u) at the other stages, and at x in addition the value g_x(e) = i.
By induction, q|b is a condition, and forces that u obeys t' and that G_b n N = H_b(u):
* *Real stages.* Below q(b) the generic real is in t'_b(u). For Cohen forcing this holds since t'_b(u) is a comeagre subset of the basic open set, coded in V[G_b]. If G_b n N = H_b(u), then c_b determines G_{b+1} n N.
* *Add and U.* N[G_b] is isomorphic to K[H_b(u)], so s_b(u) is the union of a sequence generic over N[G_b]. It is a condition as in (a): at e all coordinates are high almost everywhere, and at limits below e the members of the sequence are conditions. Being below all members, it is generic.
* *Limits.* If p'' is in G_b n N, then its restrictions are in H_{b'}(u), so p'' is in H_b(u). As both are filters generic over N, they are equal. (That q|b is a condition is clear, the support being countable.)
**The value i at x is used nowhere in the functions t', s, H.** So q is an N-generic condition below p which forces that phi has the truth value belonging to t', and e in A iff i = 1, that is, iff phi is false. QED

### 7.3 What survives
* **Theorem 1 (a) and (b)**: all of it, with Theorem R in place of N2, Theorem 5. For the plain rows in (b) use N2, Lemma 2, as before.
* **N2, Theorem 5**: false. What the proof of Theorem R gives instead: UC fails if cofinally many iterands are Add(omega1,1), and the others are Cohen, Sacks or Miller forcing or posets with generic sequences, chosen in a Borel way from N[G_b], whose union is a condition whatever the extension V[G_b] says about sets at the height e. In the Q-set example this last property fails: the union at a later stage is a condition only for the right colour of e.
* **N2, Theorem 5c and Corollary 6**: without a proof at present. For R one would need sequences generic over N[G_b] whose union is a condition for both values chosen at earlier stages. I did not check this.
* **N1, N2 Theorems 1, 4, 4a**: not affected by this error. The report `normality-check-5.md` confirms N2, Theorems 5 and 5c, and needs the same correction.

*This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
