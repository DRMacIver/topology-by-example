# Referee report on axioms-9.md: Theorem 9.1 (Tr in cells 11 and 11P with a Q-set) and Lemma R

Labels: PROVED HERE, LEAN (statement and proof read in the library, nothing rebuilt), MEMORY (published, not read here). Theorem T' of `axioms-8.md` is taken as given (`axioms-check-16.md`). r <= q means that r is stronger. "(E)" is the property of `axioms-check-8.md` 3.1. "Report 8" is that file. The repairs in sections 2 to 4 are by this reader and have had no second reader.

## 0. Errors first

1. **"Every coding poset has (E)" is FALSE** (section 1): under CH there is a legitimate tower (`IsTower`) and a set Y for which (E) fails at a club of submodels. The library obtains its tower by choice, so (E) cannot be claimed for the library's posets.
2. **The faulty step** is the remark that D ∈ M is used only to put completions into a member meeting the requirement. In `BoundedQSet/Step.lean` (`exists_step`) D ∈ N makes the function m -> (bound of the chosen extension) a member of N, and only such functions are beaten by the gaps of B_δ. The refuting extensions depend on z ∉ M, so this is lost. The refutation over the 2^|F| assignments is not where the argument fails.
3. **Repair:** a special tower, whose A_i are infinite parts of branches of 2^{<ω} (section 2). For it (E) is proved in section 3. Every theorem of `BoundedQSet` and `PartitionQSet` used here is stated for an arbitrary `Setting`, so the rest is unchanged.
4. **"R has conditions of size aleph_1 under CH" is unfounded.** Conditions of `treePoset` contain countable sets of promises, and promises are uncountable subsets of ω1 × fins. The isomorphism condition itself is true (LEAN, `isPicIn_treePoset`).
5. **The "coded versions with z_n outside the domain" do not exist in the library.** At a coding stage `withCodes` uses the same `codePoset` (`mixPoset_code`, `eval_eq_stagePoset`). There is one question (E), for both cells.
6. **Lemma R is a GAP as stated.** It needs a hypothesis on the other iterands (section 5). No entry rests on it.

**Theorem 9.1 is CORRECT AFTER REPAIR, and its four entries stand.** They rest on a paper proof with a tower that is not the library's.

## 1. Verdicts

| Step | Verdict |
|---|---|
| (E) for every C_Y | FALSE (1.1) |
| (E) for C_Y over a branching tower, also over V[G_ξ] | CORRECT AFTER REPAIR (sections 2, 3; PROVED HERE) |
| Successive refutation over the 2^F assignments, as a scheme | CORRECT (3.3) |
| Triv dense | CORRECT once the tail has (E) (4.1) |
| Isomorphism condition of R | CORRECT, reason wrong (4.2) |
| (E) for R | CORRECT: totally proper, no new reals (LEAN, `exists_total_master`) |
| (E) for Silver, random, Cohen | as in Report 8 and `axioms-check-16.md`; not redone |
| aleph_2-c.c., CH earlier, c = aleph_2 | CORRECT (4.3) |
| The 19 values of each entry | CORRECT (4.4) |
| Lemma R | GAP; CORRECT AFTER REPAIR with an added hypothesis (5) |

### 1.1 The counterexample (PROVED HERE)

Assume CH. Let N_δ (δ < ω1) be a continuous chain of countable elementary submodels, with N_δ ∩ ω1 = δ on a club; the chain then contains all reals. Build a tower as usual, but at limit δ in the club do the following. First take B_δ, a pseudo-intersection of the earlier rows with the required gaps. Choose an infinite D ⊆ B_δ, with B_δ∖D infinite, on which every partial e: ω -> 2 in N_δ is eventually undefined or eventually constant (diagonalise against countably many e). Split D into infinite sets A_δ and A_{δ+1}. Let B_{δ+1} ⊆ B_δ∖D and B_{δ+2} ⊆ B_{δ+1} be infinite with the gaps asked for. All clauses of `IsTower` hold: rows decrease modulo finite, A_i is almost contained in B_i and almost disjoint from later rows, and the gaps are kept. Let Y be such that δ ∈ Y and δ+1 ∉ Y for these δ, for example the even ordinals.

Let M contain the chain, the tower and Y, with M ∩ ω1 = δ. Then M and N_δ have the same reals. So no partial function of M is defined almost everywhere on D and equal there almost everywhere to z = A_δ: the pair (D, z) escapes M. The generic function x of C_Y is defined almost everywhere on each A_l and almost everywhere equal to Y(l) there (LEAN, density in `BoundedQSet`). Hence x is almost everywhere 1 on A_δ and 0 on A_{δ+1}, and x ∈ M[G] captures (D, z). No condition forces that (D, z) still escapes, so (E) fails. ∎

This does not refute Tr for the library's model. It shows that T' cannot be applied to it.

## 2. The branching tower (PROVED HERE)

Identify ω with 2^{<ω}, and call a set dense if each node has infinitely many extensions in it. By recursion on i < ω1 under CH keep B_i dense.
- Choose x_i ∈ 2^ω with infinitely many restrictions in B_i, and put A_i = B_i ∩ {x_i|n : n}.
- B_{i+1} is a dense subset of B_i∖A_i with gaps beyond the i-th function g_i. It exists: B_i∖A_i is dense, since each node has an extension off the branch x_i. Choose points one after another, the j-th above the j-th node (each node listed infinitely often), beyond all bounds given by g_i.
- At a limit i let i_n increase to i, and choose the j-th point of B_i in the intersection of B_{i_0}, ..., B_{i_j}, above the j-th node and beyond the gap bounds. That intersection is a dense row minus a finite set, hence dense.

A_l with l < i is almost disjoint from B_i, so x_l ≠ x_i. This is a `Setting`.

**For 11P.** `PartitionTight.exists_ground` builds the rows as sets of marks of lines. In `System.exists_joint` the marks of stage α come from an infinite set y, and `exists_advance` finds the next mark in any unbounded set. So step j may use its own set: the nodes above the j-th node in a dense pseudo-intersection of the earlier rows. The set of marks is then dense. Take A_i = B_i ∩ (branch), and let the next row avoid A_i. `Lines` and `preservesLines_codePoset` use only `Setting` and the fact that the rows of B are the marks. (Paper argument; not in Lean.)

**Separation lemma.** List distinct rows l_1, l_2, ... and values c_1, c_2, .... For each a there is s_a: ω -> 2, definable from finite data, with s_a = c_i on A_{l_i} beyond K_i for all i <= a, where K_i depends only on l_1, ..., l_i. Proof: send a node t to c_i, for the i <= a whose branch agrees longest with t, taking the least i in a tie. Agreement matters only up to the finite level where the a branches have split, so finite data suffice. On the branch of l_i itself, once it has left the branches of l_1, ..., l_{i-1}, the choice is i. ∎

So s_a lies in every elementary submodel, even if no l_i does.

## 3. (E) for C_Y over a branching tower (PROVED HERE)

Let M be countable and elementary with everything in it, δ = M ∩ ω1, C = C_Y, and let (D, z) escape M. A condition is free at n if n is not in its domain. Let p ∈ C ∩ M, let F be a finite set free for p, and s: ω -> 2 in M.

### 3.1 Dense sets

Let E ∈ M be dense open. *There is r <= p in M, free on F, with r ∪ σ below a member of E ∩ M for each σ: F -> 2, all of whose new points in B_δ, but finitely many below a fixed bound, carry the value of s.* In M put p^m = p ∪ s|(m∖(F ∪ dom p)), and choose r^m <= p^m free on F, all of whose completions on F lie in E (treat the assignments one after another, dropping the values on F each time). Each r^m is almost disjoint from some row of index below δ, so by taking a supremum in M one index i* < δ serves all m. Let g(m) bound dom r^m ∩ B_{i*}. Then g ∈ M. The gaps of B_δ beat g, so there are arbitrarily large b ∈ B_δ whose successor in B_δ exceeds g(b+1). For m = b+1 the new points of r^m in B_δ are below m, beyond the finitely many points of B_δ∖B_{i*}, so they follow s. ∎

In particular r may be taken defined almost everywhere on A_l, for a given l < δ.

### 3.2 One refutation

Let e' ∈ M be a name of a partial function to 2, k ∈ ω and σ: F -> 2. *There are r <= p ∪ σ in M, whose new points in B_δ follow s as in 3.1, and j ∈ D with j >= k, such that r forces "e'(j) is undefined or differs from z(j)".*

In M let p^m be as before with σ added. For all m and j choose r^m_j <= p^m and v^m_j ∈ {0,1} such that r^m_j forces "e'(j) is undefined or differs from v^m_j". Take i* < δ for all of them, and let g(m) bound the sets dom r^m_j ∩ B_{i*} for j <= m. Call m good if m-1 ∈ B_δ, m is large and [m, g(m)) misses B_δ, or more generally if m is large and [m, g(m)) misses B_δ.

*Case 1: for some good m there is j ∈ D with k <= j <= m and v^m_j = z(j).* Then r^m_j is as wanted.

*Case 2: otherwise.* Then v^m_j = 1 - z(j) for every good m and every j ∈ D ∩ [k, m]. In M let d(b) > b be such that, for each j <= b, if v^m_j is not constant for m >= b, it already takes both values for m in [b, d(b)). Let h(b) exceed d(b) and all g(m) with m <= d(b). As h ∈ M, for every large b ∈ B_δ the successor of b in B_δ exceeds h(b+1). So all m ∈ [b+1, d(b+1)) are good. For j ∈ D ∩ [k, b+1] the value v^m_j is then constant on this interval, hence constant for all m >= b+1, and equal to 1 - z(j). Therefore e(j) = 1 - lim_m v^m_j, defined where the limit exists, is a partial function in M which is defined and equal to z on D∖k. So e captures (D, z), a contradiction. ∎

The function h is chosen in M without reference to z. This is what replaces D ∈ M in `Meets`.

### 3.3 All assignments

Take σ_1, ..., σ_N, the assignments on F. Apply 3.2 to σ_1, drop the values on F from the result (this is again a condition below p, free on F), go on with σ_2, and so on. The last r is free on F, and r ∪ σ_i is below the i-th refuting condition. Different σ_i may use different m and j. At each step the new points in B_δ follow s, with finitely many exceptions below a bound which can be chosen before the step (start from m beyond the exceptional points B_δ∖B_{i*}, and put s on all of m).

### 3.4 Fusion

Work in the stage model W = V[G_ξ] (or V). List C ∩ M, the requirements (dense sets of M, pairs (e', k), and "defined almost everywhere on A_l", l < δ), and the functions s ∈ M. For each p and F ⊆ x+1, each requirement n and each s, all of index at most x, fix an r from 3.1 to 3.3. Let G(x) bound the indices of these r and their new points in B_δ. The iteration below ξ is bounding, so G is below a ground function, and some row j with δ <= j < ω1 has gaps beating it beyond some b_0 ∈ B_j. Assume also B_j∖b_0 ⊆ B_δ. Let b_0 < b_1 < ... be the points of B_j from b_0 on.

List [δ, j) as l_1, l_2, ... and take s_a from section 2 for the values Y(l_i). At step i put F_i = {b_0, ..., b_i}, and let s^i be s_a for the largest a <= i such that s_a has index at most b_i; these a tend to infinity. Get p_{i+1} <= p_i from requirement i, with F_i and s^i. By the choice of row j, its new points in B_δ and its index are below b_{i+1}. So b_{i+1} is still free. Let q be the union of the p_i.

*q is a condition.* It is free on B_j beyond b_0, so its domain is almost disjoint from B_j. For l < δ it was made to be defined almost everywhere on A_l, and A_l is almost disjoint from B_j, so later steps change it at finitely many places of A_l only. For l = l_i ∈ [δ, j), A_l is almost contained in B_δ, so from some step on all new points of A_l beyond K_i carry Y(l). For l >= j, A_l is almost contained in B_j, where q is free.

*q is as wanted.* An extension of q can be extended to be defined on the finite set F_i. It is then below p_{i+1} ∪ σ for some σ on F_i, hence below a member of M meeting requirement i. So q is M-generic and forces that (D, z) escapes M[G]. ∎

Functions of M[G_ξ] are bounded by functions of M ∩ V when G_ξ is M-generic, so the gaps of B_δ (which refer to ground functions) serve in 3.1 and 3.2 over V[G_ξ] as well. The condition "decided on A_l" and the separation lemma are absolute; Y may be a set of V[G_ξ], and s_a uses finitely many of its values.

## 4. The other hypotheses of T'

**4.1 Triv is dense.** Step 1 of T' uses one Silver stage in E1 and (E) for the tail. With sections 2 and 3 the tail is a countable support iteration of proper posets with (E), so the step applies. The bookkeeping must be put off E1 ∪ E2: there the task is empty and the backdrop poset is Silver or random forcing. CORRECT.

**4.2 The poset R.** `isPicIn_treePoset`, `isProperIn_treePoset` and `exists_total_master` are LEAN. That the names for treePoset are small (`IsBackdrop.small`) was not checked. This can be avoided: force instead with the bookkept Souslin trees themselves, as the library's S rows do (`withTrees`; LEAN `supplies_tree_isPicIn`, `totallyProper_souslinTree`, `supplies_tree_preservesLines`, `IsBackdrop.withTrees`). They have size aleph_1 and add no reals, so (E) is trivial. The entries below refer to this version.

**4.3 Cardinals.** Each iterand is proper with the isomorphism condition: Silver LEAN (`isPicIn_silver`), random and Cohen as posets of reals under CH, C_Y LEAN, trees LEAN. Hence aleph_2-c.c., CH at earlier stages and c = aleph_2. The ground model satisfies GCH, for 2^aleph_1 = aleph_2 and the bookkeeping.

**4.4 Values.** The coding makes a set of size aleph_1 a Q-set: ~E, ~X. All iterands except Cohen are bounding, so E2 must carry *random* forcing: d = aleph_1 gives D, ~Hu, ~Me, ~R, ~C, ~TC, ~Co, ~Z, ~O1, ~OC, ~PF (by the rules of the table). Random reals on E2 give M. Cell 11: ~Pa by `Avoiding` (LEAN, `avoiding_of_tasks`, with the version `withTasks`). Cell 11P: Pa by line preservation: C_Y and trees LEAN, random by Report 8, 4a, Silver by `axioms-check-16.md` section 5. T rows: a Souslin tree survives C_Y and Silver (LEAN), random (Knaster) and limits (LEAN). S rows: `not_existsBinarySouslinTreeIn_of_trees` (LEAN). CORRECT. The four value lists were closed under the rules at level `paper` by `tools/universe_rows.py`: no conflict.

## 5. Lemma R

The proof takes the random real x_l at stage α_l and says that it is random over N[G_{α_n}] for later n. For the random iterands this is shown; for the iterands in between nothing is said. It can fail: if some W ∈ N[G_{α_n}] with Σ |W_m|/P(m) < ∞ captures x_l from some place on, the condition "u_n(m) ∉ W_m from k on" is available, and it prevents the hits the proof needs. The manuscript uses the same device as a defence in its own plan.

*Repair.* Add the hypothesis: every other iterand preserves "x is random over N" for countable N, in the form that passes to countable support limits. The limit theorem is that of Judah and Shelah (Bartoszynski and Judah, section 6.3; MEMORY, not read here). Posets with the Sacks property qualify, because their small slaloms are covered by small slaloms of the ground model. For Silver forcing this is the usual Sacks-type fusion bound (MEMORY). For C_Y it was not checked, so the repaired lemma may not be quoted for C_Y without proof. The remaining steps (Σ d_m < ∞ by independence, the choice of q(n), density in β, width m+1) are correct. The remark that the creature posets become trivial (`Valid` fails) was not checked against Lean.

## 6. Entries

Written to `values-axioms.yaml` with `checked: true`: `tr-silver-cell11-qset-tree`, `tr-silver-cell11-qset-souslin`, `tr-silver-cell11P-qset-tree`, `tr-silver-cell11P-qset-souslin`. Values as in `axioms-9.md` section 6. The weakest points for a next reader are 3.2 (Case 2) and the marks in the 11P tower (section 2).

## 7. Log

Times from `date`, 23 December 2026, UTC. Start 03:39; readings 03:40, 03:42, 03:43, 03:45, 03:48; this file written 03:50. No Lean build, lint or test was run. The reference copies of the books are not on this machine.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
