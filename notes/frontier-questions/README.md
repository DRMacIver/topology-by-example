# Frontier Questions experiment (retired)

The proposed evaluation was abandoned on 31 December 2026. The unreleased
archive, its manifest and its site page have been removed. There is no
replacement release or pending trial. The [blind trial](audit.md) left
40 of 120 questions unanswered. The later [pilots](revision.md) informed
the model and cannot serve as independent validation.

The useful output for the project is the mathematics. See the
[research notes](../frontier-mathematics/README.md) for constructions,
proof attempts, corrections and the distinction between informal arguments
and checked results.

The rest of this directory records the experiment for reproducibility.
References to an archive or a release describe the historical candidate.
The instructions below refer to the original inputs and revisions.

## Original design

When does a topological space satisfy several prescribed conditions at once?
A question gives three to six signed predicates. The same space must
satisfy all the conditions. A negative sign negates the whole predicate.
The underlying type can be empty.

This directory documents the choice of the initial 10,000 questions. It contains the
[fitted model](model.md), the [search commands](search.sh), an
[independent check](crosscheck.py), a [joint test of constructions](images.py)
and the [validation protocol](validation.md). The trial archive included
the questions, a glossary and Lean propositions without answers.

## What counts as a gap

The input is the checked library at the revision in the archive's
`manifest.json`. The propositional theory has 394 Boolean variables, one
per property, and 8,033 unconditional clauses. A variable refers to a
property of one space. To obtain the closure of a conjunction, first check
that it is satisfiable in this theory. Then include a sign exactly when adding its
opposite makes the conjunction unsatisfiable.

A profile records signs known for a space. Neither sign need be known.
The search uses the named examples and unconditional constructions,
including those from the studies and the pair and implication surveys.
Profiles retain side conditions separately. We close the profiles under
the theory and identify those with the same signs and side conditions.
This leaves 72,680 profiles from 76,516 inputs, including 4,108 profiles
with a named representative. No input was inconsistent. We used no
hypothetical rules or examples (the `zero_shadow` flag).

We require all of the following.

* The conjunction is satisfiable in the propositional theory.
* No profile records all the signs. For every deletion at least one
  profile supplies all the remaining signs. **Every** such profile
  records the opposite of the deleted sign. Thus each individual sign
  can be reversed while preserving all the others, and different deletions
  require distinct profiles.
* Each of the 61,722 profiles recording at least 340 of the 394 properties
  explicitly contradicts at least one sign of the question. This condition uses
  known signs alone. A missing sign cannot supply a contradiction.
* We compare the question with 984 pilot questions and 6,505 distinct
  signed catalogue targets with two to fifteen conditions. We keep only
  pilots and targets that are satisfiable in the propositional theory.
  These give 6,523 distinct closures. We exclude the candidate if, on
  the same space, it implies any of these conjunctions or is implied by
  one. This includes equivalent rewordings.

A Boolean model of the clauses need not be the profile of a topological
space. Only the consequences of this particular finite theory enter
the closure calculation.

## From gaps to questions

We made the first four shortlists using the pilots and 5,507 catalogue
targets with two to six conditions. Throughout the account of these
four shortlists, the pilot and catalogue exclusions refer to 5,602
distinct satisfiable closures. The final selection also excludes
questions comparable with 998 longer targets. While none can match a question
word for word, a longer list can imply a shorter one and conversely.
The [model notes](model.md) give the counts and sources for both
exclusion files.

The question vocabulary consists of the 313 predicates used in the
pilots. All 394 predicates are available for inference. The
[anchor lists](anchors.sh) specify signed conditions required in the
higher arities. We mine triples without anchors. At arities four,
five and six we require a specified sign, pair or triple, respectively.
The searches can overlap.

We began with seven searches and added 31 triples to broaden the
six-condition search. To choose these, we sampled 12,868 distinct
five-condition questions from the earlier pool (`ef36ca6a0689575f`).
We considered triples occurring at least five times, with at least
four scores above 0.60 and between 40 and 25,000 matching profiles.
We favoured repeated high scores and many matching profiles, allowing
each property in at most four triples and each pair in at most one.
The [recorded lists](anchors.sh) are inputs to the reproduction
script. All were fixed before the validation draw.

For each of the first eight searches we sort by decreasing model score, breaking ties by
arity, number of negative signs and the tuple of signed property codes.
Only the first admissible representative of a closure is retained.
We keep up to 60,000 per search, using each property at most 9,000 times
and each pair at most 1,800 times. These caps ignore signs.

| Search | Mined | After coverage check | Retained |
| --- | ---: | ---: | ---: |
| Triples | 13,593 | 5,040 | 2,703 |
| Four | 633,530 | 233,245 | 60,000 |
| Five | 260,289 | 105,863 | 27,206 |
| Six | 35,951 | 16,977 | 5,105 |
| Hard four | 1,093,383 | 467,252 | 60,000 |
| Hard five | 488,316 | 246,580 | 31,173 |
| Tail | 786,318 | 273,050 | 60,000 |
| Further six | 391,531 | 194,781 | 27,185 |

“Hard” and “tail” are labels for anchor lists. They describe how
the lists were chosen. The score predicts a reader's response, and
neither the labels nor the score establish difficulty.

The union has 240,761 different questions. For the witness search
we use 136 unary and 10 binary constructions with applicable transfer
rules in ZFC. We apply the unary constructions to every profile and the
binary ones to every ordered pair of named profiles, including equal
arguments. Two inputs can share a computation when the operator sees
exactly the same signed facts and guard values in the relevant
argument position. The sweep uses forward inference and unit propagation.
An operator output disqualifies a question when it supplies all its signs.

The sweep produces 16,373,381 distinct sets of output signs.
These supply witnesses for 53,842 questions, leaving 186,919.
We pool all arities and apply the same ordering and closure test
again, retaining 60,000 questions.
Each property can occur at most 5,000 times and each pair at most 650
times in this shortlist.

The bounded query engine then attempts each shortlisted question. The
depth parameter is 4, with limits of 4,096 construction nodes, 1,500
candidates per variable and 12,000 prover nodes. There is no wall-clock
cutoff. We exclude answers, conditional results and matches, links to
other catalogue problems in the impact report, incomplete searches
flagged by the engine and errors. Even a completed run explores only
the constructions and arguments implemented by this engine.

The following counts give each question one classification. On the
first shortlist, the engine reported 24 positive answers, no negative
answers and 565 questions with opposite answers under different
hypotheses. Of the others, 6,140 had conditional results or matches.
A further 5,793 had links to catalogue problems. The search flagged
no incomplete queries or errors. This left 47,478 questions.

We also check consistency of each candidate's closure with constraints
on operator images. These tests include unary constructions, applying
a binary construction to the same space twice, and fixing either
argument to one of the [named examples](../../rust/tbe-frontier/src/screen.rs)
specified for this purpose. This gives $136+10(1+2\cdot 24)=626$
images per question. The solver checks the theory on the output with the
known signs of the inputs and the applicable transfer clauses.

A directed edge from one candidate to another means that the second
conjunction follows on the same space by propositional closure or on an
operator image by the forward rules. We propagate exclusions for
impossible images backwards along these edges. We collapse mutually
reachable candidates to single vertices. If any member of a component
implies a satisfiable pilot or catalogue target on the same space, or
conversely, we exclude the entire component from selection.

The selection must be an antichain. No path in either direction may
join two released questions, even through unselected candidates in the
graph. Other mathematical reductions may exist. The graph of the first
47,478 questions had 36 direct contradictions and one further exclusion
by propagation. After applying the pilot and catalogue exclusions, we
could select at most 9,002 incomparable questions, even with no frequency
or score constraints. This is the width of the remaining partial order,
computed by maximum bipartite matching. The certificate gives both
a chain cover of that size and an antichain meeting every chain.

## Extending the search

We therefore added three searches with new anchors. Of the first 60,000
shortlisted questions, 27,873 were incomparable with every satisfiable
pilot and catalogue target on the same space. We looked for signed
conditions that recur in these 27,873 questions with high scores.
Each proposed anchor occurred in at least one question scoring 0.72
or higher. A single sign had to occur at least five times at scores
of 0.60 or higher. A pair had to occur four times and a triple three
times. We required at least 120, 75 and 40 matching profiles respectively,
and at most 25,000. We favoured anchors with many high scores and
penalised repeated properties and pairs. The resulting lists have
24 single signs, 36 pairs and 36 triples.

We omitted exact duplicates of the first 240,761 questions before
checking coverage. We kept at most 60,000 per search, with the same
score ordering and closure test and caps of 6,000 per property and
1,100 per pair.

| Search | Mined | After removing duplicates of the first batch | After coverage check | Retained |
| --- | ---: | ---: | ---: | ---: |
| Further four | 759,290 | 716,077 | 228,756 | 60,000 |
| Further five | 633,496 | 631,812 | 196,747 | 27,971 |
| Further six | 283,325 | 282,087 | 108,075 | 17,660 |

The same operator sweep applied to these 105,631 questions removed
26,680 and left 78,951. We combined the survivors with the
186,919 survivors of the first sweep, omitting the first shortlist.
This let us reconsider questions that missed the first frequency caps.
For this second shortlist, we checked the two directions of implication
against the pilot and catalogue targets before applying the caps.
Of 205,870 candidates, 116,891 passed the two-way check. We kept
42,000 questions with at most 3,200 occurrences of any property and
420 of any pair. They include 18,675 from the new searches and 23,325
from the first sweep.

The bounded search gave 127 positive answers, no negative answers,
46 cases with opposite answers under different hypotheses, 1,984
further conditional results or matches and 13 further links to
catalogue problems. It reported no incomplete searches or errors.
Of the remaining 39,830 questions, 21 had contradictions on operator
images.

## More five- and six-condition questions

Among the first two shortlists, 69,873 questions passed the comparison
with the pilot and catalogue targets. We sought longer conjunctions
using some of the less frequent combinations of conditions that the
model rated highly. For pairs, we looked at the four-condition questions.
For triples, we looked at the five-condition questions. Each pair had to
occur at scores of at least 0.55 in four or more questions. Each triple
had to do so in three or more. Each also had to occur at a score of
at least 0.70 and have between 60 and 22,000 matching profiles. We
penalised high frequencies for individual properties and pairs. We chose
48 pairs and 60 triples, excluding anchors already used in that arity.

These searches omit the earlier 346,392 candidates before checking
coverage. We impose the pilot and catalogue exclusions before ranking,
then use the same order and closure test with limits of 60,000 questions,
4,000 occurrences of each property and 800 of each pair per search.

| Arity | Mined | After removing earlier candidates | After coverage check | After exclusions | Retained |
| --- | ---: | ---: | ---: | ---: | ---: |
| Five | 921,929 | 921,062 | 281,111 | 216,383 | 30,865 |
| Six | 452,579 | 452,387 | 168,956 | 130,235 | 25,334 |

The union has 56,199 questions. The operator sweep supplied witnesses
for 28,819, leaving 27,380. We took 15,058 after checking closures
and capping the use of each property at 1,500 and each pair at 220.
Of these, 9,156 have five conditions and 5,902 have six.

The bounded search gave 129 positive answers, no negative answers,
41 cases with opposite answers under different hypotheses, 448 further
conditional results or matches and seven further links to catalogue
problems. No search was incomplete or failed. Of the 14,433 remaining
questions, four had contradictions on operator images.

## Covering less frequent combinations

The first three shortlists contain 84,931 questions incomparable with
the satisfiable pilot and catalogue conjunctions on the same space.
For frequency counts we used the group scoring at least 0.55. We
avoided anchors containing a property represented at least 900 times
in this group or a pair represented at least 100 times. Both counts
ignore signs. A proposed single sign had to occur at least six times
in the group, a signed pair at least three times and a signed triple
at least twice. Each also had to occur
in a question scoring at least 0.70.

We required between 200 and 18,000 matching profiles for single signs,
between 80 and 18,000 for pairs and between 50 and 18,000 for triples.
Among the unused anchors, we favoured high average scores, support
from many questions and profiles and infrequent properties and pairs.
For each anchor we averaged the scores of all questions containing it
among the 84,931, with four extra observations at 0.40 to moderate
extreme averages based on small counts. We chose 20 signs, 60 pairs
and 74 triples.

We removed duplicates of the 402,591 earlier candidates and used the
same coverage, exclusion and closure checks as in the preceding two
searches. For each arity we kept at most 30,000 questions, with up to
2,300 occurrences of each property and 300 of each pair.

| Arity | Mined | After removing earlier candidates | After coverage check | After exclusions | Retained |
| --- | ---: | ---: | ---: | ---: | ---: |
| Four | 470,073 | 448,357 | 125,510 | 70,459 | 21,509 |
| Five | 727,006 | 726,149 | 226,269 | 143,226 | 14,587 |
| Six | 384,530 | 383,920 | 128,920 | 105,517 | 13,446 |

The sweep supplied witnesses for 18,924 of the 49,542 questions,
leaving 30,618. We retained 20,000 after the closure check, limiting
each property to 1,250 appearances and each pair to 160. Of these,
9,793 have four conditions, 6,217 have five and 3,990 have six.

The bounded search gave 37 positive answers, no negative answers,
seven cases with opposite answers under different hypotheses, 928
further conditional results or matches and eight further links to
catalogue problems. No search was incomplete or failed. Of the 19,020
remaining questions, 76 had contradictions on operator images.

## Combining the first four shortlists

These four shortlists contain 137,058 distinct conjunctions. The
bounded search reported 317 positive answers, 659 cases with opposite
answers under different hypotheses, 9,500 further conditional results
or matches and 5,821 further links. We built a single graph on all
120,761 remaining questions. Edges between different shortlists can
create paths that would be missed by treating the searches separately.

We identified conjunctions with the same closure and side conditions
before building the edges. There were 1,843,061 edges between distinct
representatives. Collapsing cycles left 103,614 components and
1,531,453 ordered pairs of distinct components connected by a path.
The image tests ruled out 137 questions directly, and propagation
ruled out four more. The full order after these exclusions has
width 33,343.

The first four shortlists let us measure the effect of the longer
catalogue targets. Among the 120,761 questions, 111 imply at least
one such target on the same space and 76 are implied by at least
one. These groups are disjoint. The pilots and shorter targets
already exclude 63 of the 187. Applying the exclusion to whole
components leaves 98,873 questions in 83,107 components, down from
98,997 in 83,224 without the longer targets.

## A fifth shortlist

We tested whether further combinations could increase the scores
without concentrating the questions on a few properties. In each of
the 83,107 eligible components we chose a representative with the
highest model score in that component. For each unused signed pair
or triple of properties we counted how often the combination occurred
in these representatives. A pair had to occur at least four times in
questions scoring 0.60 or more, a triple at least twice. Each had to
occur at least once at a score of 0.75 or more. We required between
65 and 18,000 profiles matching the combination.

We favoured combinations with many high scores. To measure repetition
we used representatives scoring at least 0.40. For each representative
we counted comparable components in that group. We also counted how
many members of the group shared each of the four MinHash bands defined
below and took the largest of these counts. We gave less weight to
questions with high counts on either measure. We further penalised
properties and pairs occurring frequently at scores of at least 0.55.
We took 72 pairs and 108 triples. Ignoring signs, no property occurred
in more than three of the pairs or four of the triples, and no two of
the triples shared a pair of properties.

We omitted duplicates of the 452,133 earlier candidates. After the
coverage check, we used the extended exclusions and kept at most
50,000 per search with at most 4,000 occurrences of each property
and 730 of each pair. We used the same score ordering and closure test.

| Arity | Mined | After removing earlier candidates | After coverage check | After exclusions | Retained |
| --- | ---: | ---: | ---: | ---: | ---: |
| Five | 1,520,042 | 1,516,259 | 492,797 | 293,965 | 40,391 |
| Six | 856,220 | 851,798 | 316,569 | 246,526 | 36,486 |

The two searches supplied 76,877 new candidates. The construction sweep
found witnesses for 32,118, leaving 44,759. We combined these with the
323,868 survivors of the earlier sweeps and set aside the 137,058
questions already shortlisted. This let us reconsider questions of all
four arities, including those omitted by the earlier frequency limits.

Of the remaining 231,569 candidates, 49,990 were incomparable
on the same space with all the earlier shortlisted questions and all
satisfiable pilot and catalogue targets, including the longer targets.
We applied the score and closure rule, limiting each property to 1,200
occurrences and each pair to 180. We kept 12,000 questions. Of these,
7,578 came from the new searches and 4,422 from the earlier sweeps.
The shortlist contained 68 triples and 824, 6,881 and 4,227 questions
of arities four, five and six, respectively.

The bounded search found 72 positive answers, 16 cases with opposite
answers under different hypotheses and 323 further conditional results
or matches. There were no negative answers, further links to catalogue
problems, incomplete queries or errors. Of the remaining 11,589
questions, two had contradictions on operator images.

## The combined graph

Of the 149,058 questions on the five shortlists, the bounded search
found 389 positive answers, 675 cases with opposite conditional answers,
9,823 further conditional results or matches and 5,821 further links
to catalogue problems. The graph on the remaining 132,350 questions
had 1,902,624 edges between distinct representatives. After collapsing
cycles, 114,764 components remained. The largest contained 104
questions. There were 1,578,851 ordered pairs of distinct components
connected by a path.

We excluded 139 questions by the image tests and four more by
backward propagation. These 143 questions occupy 131 components.
Before the pilot, catalogue and score exclusions the remaining
order had width 38,561.

For the final selection we use `extended-exclusions.json`, including
the 921 further closures from the longer catalogue targets. This test
withholds 20,408 components, including 30 already excluded by
the image tests and propagation. After both exclusions, 110,460
questions remain in 94,255 components. The width is now 33,276.

## Final selection

We compared selections by their scores, the number of questions
admitted and the frequencies of properties and combinations.
For example, a trial with limits of 800 per property, 100 per pair,
40 per triple and 100 per MinHash band gave 9,883 questions. That
trial used 0.32 as its score threshold, groups of 32, weight 160 on
the score and otherwise the same settings as below. We chose the
following parameters before the validation draw.

We discard questions scoring below 0.34. This leaves 57,355
questions in 47,272 components. Maximum bipartite matching on the
order restricted to those components gives an antichain of size 16,550.
The reachability test still includes paths through ineligible questions.
We shuffle the eligible questions. For each component of this antichain
we take the representative with the highest score, breaking ties in
shuffled order. We visit the components in order of first appearance
in the shuffle.

We impose limits as we choose questions from this antichain.

* Every question has a different set of properties even if signs
  are ignored.
* At most 900 questions use any one property, 120 any pair and
  44 any triple, irrespective of signs.
* Given a list of signed conditions, at most 10 questions reduce
  to that list on deleting a single condition. This limits variations
  on the same question.
* For each question take the set of all profiles witnessing one of
  its deletions. For any two questions the Jaccard similarity of these
  sets, the size of their intersection divided by that of their union,
  is at most 0.9. We check the exact intersection whenever the
  sizes alone do not suffice.
* We also limit repeated use of similar sets with four MinHash bands.
  A band records the least value of each of two hash functions over
  the set of profiles witnessing deletions. At most 125 selected
  questions agree on the two minima in any band.

We take successive groups of up to 64 representatives, skipping
those that would break a limit. From each group we retain the question
minimising

$$
  0.08 U + V + \log(1 + M) - 200 p.
$$

Here $p$ is the predicted probability of an UNSOLVED response. The
number $M$ counts named profiles with two missing signs. Such a
profile supplies all the other signs, leaves those two undecided and
is consistent with the question in the propositional theory.
For $U$, compare the sets of profiles witnessing deletions with those
of each question already chosen. For two sets of sizes $a$ and $b$
the contribution is the size of their intersection divided by $\sqrt{ab}$.
Sum these contributions over the earlier questions. For $V$, let $P_i$
and $S_i$ be the sets of strict predecessors and strict successors of
component $i$ in the full graph of 114,764 components, including
ineligible ones. For a candidate in component $i$ sum

$$
  \frac{|P_i \cap P_j| + |S_i \cap S_j|}
       {\sqrt{(1+|P_i|+|S_i|)(1+|P_j|+|S_j|)}}
$$

over the components $j$ of earlier choices. This discourages questions
with many of the same consequences or antecedents.

We pool the remaining members of all groups and consider them in
decreasing order of model score, enforcing the same limits. The first
pass gave 256 questions and the second gave 9,744.

We repeated the bounded query check on these 10,000 questions.
It gave no new answers or links and no question needed replacing.
We shuffle the selection so that a prefix of the release can include
questions from either pass. We use seed 1773 and add 314159 for this
final shuffle.

The selection uses 285 properties. Counting a property and its
negation separately gives 513 signed conditions. The questions have
49,552 occurrences of these conditions in total. There are 38 triples,
3,137 questions with four conditions, 4,060 with five and 2,765 with
six. Each frequency limit is attained, and the largest Jaccard
similarity is exactly $9/10$. Of the 10,000 questions, 6,679 have
exactly one negative condition and 298 have none. The mean predicted
probability of an UNSOLVED response is 57.8%. The [blind trial](validation.md)
tested this prediction on a stratified sample. The [trial report](audit.md)
compares the predictions with the first responses and gives the results
of the subsequent proof checks.

Dropping one condition at a time gives 49,552 lists, of which
43,675 are distinct. Every list has a witness. Counting repetitions,
45,968 lists have a witness among the profiles with a named
representative. For 7,655 of the original questions this holds for
every deletion. These counts concern witnesses to the shorter lists.
None of those witnesses satisfies the original question.

## How many questions can share a witness?

For 41,083,866 of the 49,995,000 pairs of questions, the closures
force opposite signs of some property. To bound the number of
questions sharing a witness, group the questions so that every two
in the same group force opposite signs. Start with the questions in
the fewest such pairs, breaking ties by release order. Put each question
in the first group where it fits, starting a new group if necessary.
This gives 1,066 groups. A single space can satisfy at most
one member of each group.

The 8,033 unconditional clauses give a sharper bound. Among all truth
assignments to the 394 properties satisfying these clauses, the largest
number of questions satisfied by one assignment is **1,018**. A space
can therefore answer at most 1,018 questions positively. The computation
does not establish that any space attains the bound.

Give each question an indicator whose truth requires all its signed
conditions. Award one point per group in which at least one indicator
is true. We can turn on the indicators of all satisfied questions
simultaneously, and at most one can be true in each group. Thus the
maximum score equals the maximum number of satisfied questions.
The check uses RC2 to solve this MaxSAT problem, then discards the
indicators and checks the clauses and the score on the original signs.

## Joint consistency check

As a further test, [images.py](images.py) uses MiniSat to check a single
formula for the input space and all 626 operator images simultaneously.
All constructions use **the same** Boolean assignment for the sought
space. For instance, two constructions might separately permit a
candidate by making opposite choices for an undetermined sign. A joint
model must make those choices agree.

Every space gets its own copy of the unconditional property clauses
and guarded implications. We constrain 24 fixed inputs by their known
signs and side conditions. The output variables for distinct constructions
are separate. We impose the transfer clauses with their guards and
the rules that propagate side conditions. The witness sweep and graph
require both the theorem's side conditions and those of the individual
clause. In the joint test we use the conditions of each direction.
For 111 forward implications a separate proof removes a nonemptiness
assumption required for the converse. With these stronger forward rules we
checked the affected constructions again. They gave no additional
witnesses for the 529,010 candidates and no additional edges in the
graph on 132,350 questions. We assume no extra axioms. Satisfiability
is a necessary condition for a witness. It supplies no topology.

One assignment can satisfy several questions. To find such assignments
quickly, we try groups of conditions that are compatible in the theory
of the input alone. After a successful call we compare the model with
each remaining question. We accept a question only if the model contains
all its signs. If the group fails, we test the first question on its
own. We reject a question only when its own conditions are inconsistent
with the joint constraints. For a separate solver call on every question,
pass `--individual` to `images.py`.

We checked all 132,350 candidates in the combined graph with the
joint test. It gave exactly the 139 direct contradictions found by
the separate tests. The four questions excluded by propagation
passed the joint test.

## Reproducing the search

Use a clean checkout of the full repository revision in the manifest,
on a 64-bit system. We used Linux x86-64 with Python 3.14.10 and
Rust 1.100.1. Run the following in the repository root. The
intermediates are large and the bounded queries may take hours. Stages
can be invoked separately, in this order. Start with an empty directory.
The sweep refuses to overwrite its output files. The export stage
requires a new or empty bundle directory and checks that the archive
path is unused. Before mining, the script checks the exported inputs
against [their hashes](inputs.sha256).
Before each screening step it checks the hashes for the corresponding
shortlist ([first](shortlist.sha256), [second](wide-shortlist.sha256),
[third](plus-shortlist.sha256), [fourth](balance-shortlist.sha256)
or [fifth](prospect-shortlist.sha256)). These checks cover each union
before and after the operator sweep. A successful sweep can be reused
for all the subsequent bounded queries.

```sh
uv sync --frozen
cargo build --release --locked --manifest-path rust/Cargo.toml -p tbe-frontier
work=work/frontier-questions-v1
run=notes/frontier-questions/search.sh
bash "$run" "$work" inputs prepare
bash "$run" "$work" mine rank combine wide-mine wide-rank wide-combine
bash "$run" "$work" plus-mine plus-rank plus-combine
bash "$run" "$work" balance-mine balance-rank balance-combine
bash "$run" "$work" prospect-mine prospect-rank prospect-combine
bash "$run" "$work" sweep-all shortlist wide-shortlist plus-shortlist balance-shortlist
bash "$run" "$work" prospect-shortlist
bash "$run" "$work" screen wide-screen plus-screen balance-screen prospect-screen merge dag
# Optional. Reproduce the bound of 9,002 on the first shortlist alone.
bash "$run" "$work" first-width
bash "$run" "$work" select verify export crosscheck images
```

Because the anchor lists are fixed, a single `sweep-all` stage can
check all 529,010 candidates against the same construction outputs.
For lower peak memory, use `sweep-stream` in place of `sweep-all`. This
checks blocks of up to 65,536 outputs and can count the same output
in more than one block. The surviving questions must match byte for
byte. To replay the original sweeps separately, replace `sweep-all`
with `sweep wide-sweep plus-sweep balance-sweep prospect-sweep`.

The independent `crosscheck` stage checks the fitted parameters and
pilot names and signs, then recomputes the pilot and catalogue exclusions
with CaDiCaL. It runs `crosscheck.py "$work" --long-targets --bundle "$work/bundle"`.
From the unpacked archive and rebuilt inputs it checks all signed
faces and counts the deletions witnessed by named profiles. It also
checks coverage, satisfiability, exact consequences, scores and absence
of same-space implications. It verifies that property sets are distinct
and computes the maximum Jaccard similarity and largest MinHash bucket
from the profiles witnessing the deletions. It reports the number of
pairs with opposite forced signs and repeats the grouping argument
for the bound on shared witnesses.

The MaxSAT check was added after the release revision. To include it,
run the [current checker](crosscheck.py) from the root of the release
checkout with the same inputs, binary and unpacked bundle. Set
`checker` to the absolute path of the current `crosscheck.py`.

```sh
.venv/bin/python "$checker" "$work" --long-targets --bundle "$work/bundle"
```

Checking operator paths through discarded candidates requires the
graph from the search. The full graph check runs before export.
The [trial report](audit.md) records the SHA-256 of the historical archive.

To check the printed propositions, build the library at the same revision
and run the following.

```sh
(cd lean && lake exe cache get && lake build --wfail)
uv run python -m topology_by_example.frontier_dataset typecheck-lean \
  --questions "$work/tbe-eval-frontier-questions-v1.0.0.tar.gz"
```

The default check imports the public interface of `TopologyByExample`
using the same Lean module system as a reader. Keep Lake's
`lean/.lake/build/ir/TopologyByExample.setup.json` after building.
The checker uses this import information to limit the number of files
it maps into memory. For a partial build append `--property-modules`.
This imports the definition modules used by the questions and their
dependencies.

For each question the catalogue checker verifies by reflexivity that
the exported proposition agrees with a conjunction built independently
from the signed predicates in the library, under the same existential
quantifiers. This checks the translation. It leaves the existence
question to the reader.

## Replaying the validation draw

After freezing the order and archive, unpack the release into an empty
directory and compare both draws. The second uses the public bundle and
rebuilt inputs, without the reserve or graph.

```sh
root=tbe-eval-frontier-questions-v1.0.0
mkdir "$work/unpacked"
tar -xzf "$work/$root.tar.gz" -C "$work/unpacked"
uv run python tools/frontier_calibration.py --items "$work/final.json" \
  --out "$work/blind" draw --kb "$work/kb.json" \
  --metadata "$work/property_metadata.json" --seed 17732601
uv run python tools/frontier_calibration.py --items "$work/unpacked/$root" \
  --out "$work/replay" draw --kb "$work/kb.json" --pool "$work/pool.bin" \
  --model-json "$work/scoring.json" --holdout "$work/extended-exclusions.json" --seed 17732601
diff -qr "$work/blind" "$work/replay"
```

The comparison covers every reader packet and the private key. Follow the
[validation protocol](validation.md) for the attempts, independent review
and proof checks. The raw attempts are private. Replaying the random draw
does not reproduce a reader's judgement.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
