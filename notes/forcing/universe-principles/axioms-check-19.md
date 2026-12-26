# Second reading of the repairs in axioms-check-17.md (Tr in cells 11 and 11P with a Q-set)

Labels: PROVED HERE, LEAN (statement read in the library, nothing rebuilt). r <= q means that r is stronger. Theorem T' of `axioms-8.md` and the preservation facts quoted from `axioms-check-8.md` 4a and `axioms-check-16.md` 5 are taken as given.

## 0. Errors first

1. **The counterexample 1.1 is wrong as written, and repairable.** It splits D into A_δ and A_{δ+1} and takes B_{δ+1} ⊆ B_δ∖D. Then A_{δ+1} is disjoint from B_{δ+1}, against clause (2) of `IsTower` (A_i ⊆* B_i). Repair in section 1. The statement "(E) fails for some legitimate tower" stands.
2. **The 11P tower is described too briefly** in two places: the family A of the library's recursion has to be changed, and the sequence of marks needs a uniform choice. Both are routine; details in section 3.
3. **"But finitely many below a fixed bound" in 3.1 and 3.3 is unnecessary.** There are no exceptions (section 2.1).
4. **The table of (E) in section 1 omits a poset.** In cell 11 the stages with a closed family use `thinPoset`. It has (E), being `FinitelyDecisive` (LEAN `thinPoset_finitelyDecisive`; Lemma 2 (iii) of `axioms-check-8.md`).

No error touches the theorem. **Section 3.2, Case 2, is CORRECT. The four entries stand, `checked: true` is kept, and `values-axioms.yaml` was not changed.**

| Step | Verdict |
|---|---|
| 1.1 counterexample | FALSE as written; CORRECT AFTER REPAIR |
| 2 branching tower, cell 11 | CORRECT |
| 2 tower for 11P | CORRECT, details added (section 3) |
| 2 separation lemma | CORRECT |
| 3.1 dense sets | CORRECT, no exceptional points |
| 3.2 Case 1, Case 2 | CORRECT |
| 3.3 all assignments, 3.4 fusion | CORRECT |
| (E) over V[G_ξ] | CORRECT, argument simplified (2.4) |
| Q-set with the new tower | CORRECT |
| 13 values of each entry | CORRECT |

## 1. Repair of 1.1 (PROVED HERE)

At a limit δ in the club choose the infinite set D ⊆ B_δ, on which every partial e in N_δ is eventually undefined or eventually constant, thin enough to have gaps beyond g_δ and g_{δ+1}. Split D into three infinite sets A_δ, A_{δ+1}, B_{δ+2}, and put B_{δ+1} = A_{δ+1} ∪ B_{δ+2}. Now A_{δ+1} ⊆ B_{δ+1} ⊆ B_δ, the row B_{δ+1} is disjoint from A_δ, and B_{δ+2} is disjoint from A_{δ+1}. All clauses hold. Use the pair (A_δ ∪ A_{δ+1}, A_δ). The rest of 1.1 is unchanged.

## 2. The proof of (E)

**2.1 No exceptional points.** Take m beyond F and beyond the finite set B_δ∖B_{i*}. A new point of r^m in B_δ is either below m, and then p^m gives it the value of s, or at least m, and then it lies in B_{i*} ∩ [m, g(m)), which misses B_δ. So all new points follow s, and nothing accumulates over the 2^|F| steps of 3.3.

**2.2 Case 2 of 3.2, checked line by line.**
- *The array is in M.* p, σ, s, e' are in M and σ is finite. For all m, j some r^m_j and v^m_j as required exist: decide whether e'(j) is defined and, if so, its value w, and take v = 1 - w. A choice function in M gives (m, j) -> (r^m_j, v^m_j). Neither D nor z is used. Then i*, g, d, h are in M.
- *All m ∈ [b+1, d(b+1)) are good.* Let b ∈ B_δ be large with successor b'. The function b -> h(b+1) is in M, so b' > h(b+1), hence b' > g(m) for all m <= d(b+1). So [m, g(m)) ⊆ (b, b') misses B_δ.
- *Constancy.* Let j ∈ D, k <= j <= b+1. Every m in the interval satisfies m >= j. As Case 1 fails, v^m_j = 1 - z(j) throughout the interval. By the definition of d(b+1), a value that is not constant from b+1 on takes both values in this interval. So it is constant from b+1 on, and equal to 1 - z(j).
- *Capture.* For a fixed j ∈ D∖k there is a large b ∈ B_δ with b+1 >= j. So lim_m v^m_j exists and is 1 - z(j). The function e(j) = 1 - lim_m v^m_j is defined in M from the array alone. It is defined on D∖k and equal to z there. This contradicts escaping.

In particular "for infinitely many b" is enough, and different j may use different b.

**2.3 Fusion 3.4.** G(x) is finite: every r involved is a condition in M, hence almost disjoint from some row of index below δ, hence from B_δ. G belongs to W and is dominated by a ground function. A row j >= δ of index above that of the function beats it. At step i the condition p_i, the set F_i ⊆ b_i + 1, requirement i and s^i all have index at most b_i. So the new points in B_δ are below b_{i+1}, and none is in F_i. Hence dom q ∩ B_j lies below b_0. For l ∈ [δ, j) each step changes finitely many points of A_l ∩ B_δ, and from some step on they get the value Y(l) beyond K_l. The set A_l∖B_δ is finite. Therefore q is a condition, and it belongs to W. The set "defined almost everywhere on A_l" is open and dense and belongs to M for l < δ. (E) speaks of one pair (D, z) at a time, as the proof does.

**2.4 Over W = V[G_ξ].** Let M be countable and elementary in H(θ)^W, with the tower and the ground enumeration (g_ν : ν < ω1) in it. A function of M is dominated by some g_ν (bounding), and by elementarity ν can be taken in M, so ν < δ. So the gaps of B_δ ⊆* B_{ν+1} beat it. No genericity of G_ξ over a ground submodel is needed.

**2.5 Separation lemma.** Let N be a level at which the a branches have split. The value s_a(t) depends only on t and the restrictions x_{l_i}|(N+1): if t agrees with one branch beyond N, that branch is unique and wins; otherwise the lengths of agreement can be read off the restrictions. On x_{l_i}|n the branch l_i agrees fully. An earlier branch agrees less once n is beyond the splitting from it, and a later branch loses ties. So K_i depends on l_1, ..., l_i only.

## 3. The tower for 11P

Read in Lean: `PartitionTight/Row.lean` (`Advance`, `exists_advance`, `Built`), `Stage.lean` (`exists_isStage`), `System.lean`, `Ground.lean`, `OneStep.lean` (`IsLine`, `PreservesLines`), `PartitionQSet/Partition.lean` (`Lines`), the statement and proof head of `preservesLines_codePoset`, and `Codes.lean` in part.

- *What restricts a mark.* The conditions on the next mark z in `Advance` are z > H and z >= the codes of finitely many nodes; both are kept by enlarging z. The remaining clauses only ask for a large bound after z is chosen. So z can be taken from any unbounded set, and this set may depend on the step. "Meets every positive tree" (`Built.meets`) holds for every such sequence.
- *Dense marks.* At stage α let y be a dense pseudo-intersection of the sets B_β∖A_β (β < α) with gaps beyond the functions required. It is found as in section 2 of the report. Let t_0, t_1, ... list the nodes, each infinitely often, and take the j-th mark in y above t_j. The set of marks is a subset of y, so it keeps the gaps and the almost inclusions, and it is dense. In `exists_isStage` the requirement "mark ∈ y" becomes "mark ∈ y and mark extends t_j". This is still arithmetical in the data, as needed for U ∈ V and for `IsLine.arith`.
- *The family A.* The library defines A_i = B_i∖B_{i+1} after the recursion (`exists_isTower_of_steps`). These sets are not inside branches. So the recursion has to choose x_i and A_i = B_i ∩ {x_i|n : n} at stage i, and later rows must almost avoid A_i. `Lines` contains A only through `Setting` and `params` (A ∈ N, reached by putting A into the parameter X). `IsLine`, `Fast` and `Covers` do not mention A, and `IsLine.marks` asks that the row of B at the height of N be the set of marks. That holds by construction.
- *Consequence.* `Lines V C B A e X` holds for the new tower. `preservesLines_codePoset`, `withCodes_preservesLines` and `Lines.closedPartitionIn` are stated for arbitrary B and A with these properties, so they apply. `IsNGenericIn` conditions for line preservation and conditions for (E) may be different: Pa and Tr are separate statements about the last model.

This is a paper argument; the changed recursion is not in Lean.

## 4. The Q-set and the values

*Q-set.* `existsQSetIn_of_codes` and `existsQSetIn_of_tasks` (LEAN) assume only `Setting` for the tower, dominated new functions, properness, the aleph_2-chain condition, small conditions, and bookkeeping that takes each small value arbitrarily late. Nothing about the choice of the tower enters. The rows A_i are infinite and pairwise almost disjoint, so they give aleph_1 different points. The bookkeeping can have its tasks off E1 ∪ E2, since the complement contains all successor ordinals.

*Branches are different.* If l < i and x_l = x_i, then A_i ⊆* B_l ∩ {x_l|n : n} = A_l, while A_l ∩ B_i is finite. Contradiction, as A_i is infinite.

*Values.* The Q-set gives ~E and ~X. All iterands are bounding (Silver, random, C_Y, `thinPoset`, Souslin trees), so d = aleph_1. Random reals on E2 give M. ~Pa in cell 11 is `avoiding_of_tasks` (LEAN), which does not depend on the other iterands. Pa in cell 11P is section 3 with the facts quoted for Silver and random forcing. Preservation of Souslin trees by the task posets is LEAN for every `Ground` (`supplies_task_preservesSouslin`). For the S rows `IsBackdrop.withTrees` and `not_existsBinarySouslinTreeIn_of_trees` were read as statements.

*Test by SAT* (rules at level `paper` of `tools/universe_rows.py`, 236 clauses): each of the four lists is satisfiable and fixes all 13 exact values. They are ~BN, ~X, D, ~C, ~Hu, ~Me, ~R, M, ~E, ~Z, ~Co, with O or ~O and Pa or ~Pa as the names say.

## 5. Not checked

Theorem T' itself; (E) for Silver and random forcing; `Fusing` for Silver and random forcing; that names for Silver and random forcing are small in the sense of `IsBackdrop.small`; Lemma R (section 5 of the report; no entry uses it). No Lean build, lint or test was run. No web search was made, and nothing is said about novelty.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
