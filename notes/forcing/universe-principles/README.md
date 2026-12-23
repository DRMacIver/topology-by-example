# Fourteen more properties: working notes

These notes extend the study of [which topological properties occur together](../universe-combinations.md)
to the fourteen properties without an exact translation, and to the set-theoretic principles that decide them.
[The brief](brief.md) gives the aim and the rules.

**These are drafts of ordinary mathematical arguments, not Lean results.** A combination counts as realised only
once Lean proves it. Each manuscript is checked by an independent reader who did not write it, and the reports are
kept here. A manuscript may be older than its report, or contain newer sections that have not been checked.

| Properties | Manuscript | Reports |
|---|---|---|
| F, Hp | [normality](normality.md), [second paper](normality-2.md), [third paper](normality-3.md), [fourth paper](normality-4.md), [fifth paper](normality-5.md), [does F imply Hp](f-implies-hp.md), [second part](f-implies-hp-2.md), [third part](f-implies-hp-3.md) | [first](normality-check.md), [second](normality-check-2.md), [third](normality-check-3.md), [fourth](normality-check-4.md), [fifth](normality-check-5.md), [sixth](normality-check-6.md), [seventh](normality-check-7.md), [eighth](normality-check-8.md), [ninth](normality-check-9.md) |
| L, N, K | [perfect normality](perfect-normality.md), [further models](perfect-normality-2.md), [third paper](perfect-normality-3.md), [fourth paper](perfect-normality-4.md), [fifth paper](perfect-normality-5.md), [sixth paper](perfect-normality-6.md), [cells 11 and 11P](perfect-normality-7.md), [eighth paper](perfect-normality-8.md), [N with a Souslin tree](perfect-normality-9b.md) ([report](perfect-normality-check-9.md)), [N, large powers and Q-sets](perfect-normality-10.md) ([report](perfect-normality-check-10.md), [second part](perfect-normality-check-11.md)), [L with d = aleph_1](perfect-normality-9.md) ([report](perfect-normality-check-12.md)), [L in cells 11 and 11P](perfect-normality-12.md) ([report](perfect-normality-check-13.md)), [N in 26 rows](n-rows-proof.md) ([report](n-rows-check.md)), [with a Souslin tree](perfect-normality-13.md) ([report](perfect-normality-check-19.md)), [three rows](perfect-normality-15.md), [on N](perfect-normality-11.md) ([report](perfect-normality-check-14.md)), drafts [on L](perfect-normality-14.md) and [on large powers](weak-diamond-more.md), [full systems and Q-sets](ostaszewski-check-1.md), [hit systems](ostaszewski-check-2.md) | [first](perfect-normality-check.md), [second](perfect-normality-check-2.md), [third](perfect-normality-check-3.md), [fourth](perfect-normality-check-4.md), [fifth](perfect-normality-check-5.md), [sixth](perfect-normality-check-6.md), [seventh](perfect-normality-check-7.md), [eighth](perfect-normality-check-8.md) |
| Mp, Al | [Menger and α-spaces](menger-alpha.md), [second paper](menger-alpha-2.md), [third paper](menger-alpha-3.md), [fourth paper](menger-alpha-4.md), [fifth part](menger-alpha-5.md), [sixth part](menger-alpha-6.md) | [first](menger-alpha-check.md), [second](menger-alpha-check-2.md), [third](menger-alpha-check-3.md), [fourth](menger-alpha-check-4.md), [fifth](menger-alpha-check-5.md) |
| T, A, B, J, V, I | [compactness and convergence](compact-convergence.md), [second part](compact-convergence-2.md), [J and T](j-and-t.md), [second part](j-and-t-2.md), [J with a Q-set](j-and-t-check-2.md), [B, second part](property-B-check-3.md), [B, third part](property-B-check-4.md), [B with a Souslin tree](property-B-proof-side-4.md) ([report](property-B-check-6.md)), [B in cell 1](sequential-models-check.md), [B fails, fourth paper](property-B-4.md), [B fails in a power row](property-B-5.md) ([report](property-B-check-7.md)), [more rows](property-B-6.md) ([second reading](property-B-check-8.md), [third reading](property-B-check-11.md)), [A and B with s = aleph_1](property-B-7.md) ([report](property-B-check-12.md)), [more rows with s = aleph_1](property-B-8.md) ([report](property-B-check-14.md)), [B with Q-sets](property-B-proof-side-7.md) ([report](property-B-check-13.md)), [second part](property-B-proof-side-8.md), [plain rows](property-B-proof-side-9.md), [fan guessing gives a Souslin tree](fan-no-tree.md), attempts [with a Souslin tree](property-B-proof-side-5.md) and [with a large power](property-B-proof-side-6.md), [a plan for Lean](property-B-lean-plan.md) ([report](property-B-check-9.md)), [a check of the method for free sequences](property-B-check-10.md), [property V](property-V.md), [V and Q-sets](property-V-2.md), [a model of V with a Q-set](property-V-3.md), [further Q-set rows](property-V-4.md), [when B holds](property-B-proof-side.md), [second part](property-B-proof-side-2.md), [third part](property-B-proof-side-3.md), [property I](property-I-4.md), [small splitting number](property-I-5.md) ([report](property-I-check-5.md)), [its power row](property-I-7.md) ([report](property-I-check-6.md)) | [first](compact-convergence-check.md), [second](compact-convergence-check-2.md), [third](compact-convergence-check-3.md), [fourth](compact-convergence-check-4.md), [J and T](j-and-t-check.md), [property V](property-V-check.md), [V with a Q-set](property-V-check-2.md), [property I](property-I-check-4.md), [when B holds](property-B-check-2.md) |
| B | [property B](property-B.md), [second paper](property-B-2.md), [third paper](property-B-3.md) | [second paper](property-B-check.md) |
| I | [property I](property-I.md), [the case s = c](property-I-2.md), [Martin's axiom](property-I-3.md) | [second paper](property-I-check.md), [third paper](property-I-check-2.md), [iteration](property-I-check-3.md), drafts on the case s = c: [conditional refutation](property-I-7b.md) ([report](property-I-check-7b.md)), [its rows](property-I-7c.md) |
| Tr and the principles | [axioms](axioms.md), [second paper](axioms-2.md), [third paper](axioms-3.md), [fourth paper](axioms-4.md), [fifth paper](axioms-5.md), [sixth paper](axioms-6.md), [seventh paper](axioms-7.md), [eighth paper](axioms-8.md), [ninth paper](axioms-9.md), [tenth paper](axioms-10.md) | [first](axioms-check.md), [second](axioms-check-2.md), [third](axioms-check-3.md), [fourth](axioms-check-4.md), [fifth](axioms-check-5.md), [sixth](axioms-check-6.md), [seventh](axioms-check-7.md), [eighth](axioms-check-8.md), [ninth](axioms-check-9.md), [tenth](axioms-check-10.md), [eleventh](axioms-check-11.md), [twelfth](axioms-check-12.md), [thirteenth](axioms-check-13.md), [fourteenth](axioms-check-14.md), [fifteenth](axioms-check-15.md), [sixteenth](axioms-check-16.md) |

Further readings: [the first space](efimov-check-1.md), [K and N](perfect-normality-check-16.md), [Martin's axiom keeping an L-space](perfect-normality-check-17.md), [an L-space without Souslin trees](perfect-normality-check-20.md), [towers](axioms-check-18.md), [branching towers](axioms-check-19.md), [random reals and automorphisms](axioms-check-20.md).

More recent parts, read independently unless marked as a draft:

- L, N, K: [Souslin trees and generic L-spaces](perfect-normality-16.md) ([report](perfect-normality-check-22.md), and [a reading](perfect-normality-check-23.md) of the rows with random reals), readings of the [three rows](perfect-normality-check-18.md) and of the [models without L](perfect-normality-check-21.md), [K with large covering](axioms-check-21.md).
- L with a large power of aleph_1: [paper](perfect-normality-18.md) ([report](perfect-normality-check-24.md)); [further attempts](perfect-normality-19.md) (draft), [L true with a large power, and a limit lemma](perfect-normality-20.md) (draft; [report](perfect-normality-check-25.md)), [L fails in cells 4 and 9](perfect-normality-22.md) (draft; reports [one](perfect-normality-check-26.md), [two](perfect-normality-check-27.md)), [N with a Souslin tree and Q-sets](perfect-normality-21.md) ([report](perfect-normality-check-28.md), which corrects two statements), [plan for Lean](pn-lean-plan.md).
- A, B: [property A](property-A.md) ([report](property-A-check.md) on sections 1 to 6), [the isomorphism condition for far relations](far-relations-pic.md), [B fails in seven more rows](property-B-9.md) ([report](property-B-check-17.md)), [eight more](property-B-10.md) ([report](property-B-check-19.md)), [a principle for sequences without Souslin trees](property-B-check-18.md) ([report](property-B-check-21.md)), [report on B with one-sided coding](property-B-check-20.md), [attempts on the rows with a Q-set](property-B-11.md), [A in the power rows](property-A-power.md) ([report](property-A-check-2.md)), [A in the rows with a Q-set](property-A-Q.md) (reports [one](property-A-check-3.md), [two](property-A-check-4.md)), [B in five more rows with a Q-set](property-B-proof-side-11.md) ([report](property-B-check-22.md)), [plan for rows without Souslin trees in Lean](r-star-lean-plan.md) ([report](r-star-check-2.md)), [a space from splitting along a tree](efimov-space.md) ([report](efimov-check-2.md)), [random splitting with a Q-set](property-B-12.md) (draft), [B with a Souslin tree](property-B-proof-side-12.md) (draft), [one-sided coding](one-sided-lean-plan.md) ([report](property-B-check-23.md)), [plan for A in Lean](a-lean-plan.md), [plan for many relations at once](joint-far-lean-plan.md), [free or bounded sets with random reals](joint-lean-check.md) (report), [plan for Lean](b-rows-lean-plan.md), readings of [the plain rows](property-B-check-15.md) and [the power rows](property-B-check-16.md).
- Joint values of several properties in one model: [first group](joint-values-1.md) ([report](joint-values-check-1.md)), [second group](joint-values-2.md) (drafts).
- I: readings of its rows, [first](property-I-check-7c.md) and [second](property-I-check-7d.md) part, [a model without large cardinals](property-I-8.md) ([report](property-I-check-8.md)), [ninth part](property-I-9.md) ([report](property-I-check-9.md)), [~I in cell 1](property-I-11.md) ([report](property-I-check-12.md)), [large splitting number](property-I-10.md) ([report on its later sections](property-I-check-13.md)) ([report](property-I-check-11.md)), [plan for Lean](i-goodness-lean-plan.md) ([report](property-I-check-10.md)).
- Mp, Al: [seventh part](menger-alpha-7.md), [eighth part](menger-alpha-8.md), [Al in cell 6B](al-6B.md) ([report](al-6B-check.md)).
- Tr: [eleventh paper](axioms-11.md) ([report](axioms-check-22.md)), [random reals over iterations](axioms-12.md) ([report](axioms-check-23.md)), [bounding models](axioms-13.md) ([report](axioms-check-24.md)), [plan for cell 6](tr-cell6-lean-plan.md) ([report](axioms-check-25.md)), [plan for splitting trees](sp-lean-plan.md), [cell 10](axioms-14.md) (draft).

The constructions for the eight rows left open by the Lean models are those of [the notes on eight models](https://github.com/DRMacIver/topology-by-example/pull/1717); our readings of them: [the core](eight-check-1.md), [Q-sets and one random real](eight-check-2.md), [the mixed iteration](eight-check-3.md), and why [a simpler iteration fails](eight-short.md).

## Later parts

Titles as in the files. A paper without a report below has had no independent reader.

### Papers and drafts

- [Lean plan for the rows 2 power S and 2 plain S (part M, Wip/EightModels/Mixed/)](eight-mixed-plan.md)
- [Mp => ~Tr, Mp => J, C => B, Co => B: unfinished work](joint-values-10.md)
- [Joint values 12: does A imply B? Undecided; structure of a witness, and a plan with its stop](joint-values-12.md)
- [Joint values, third parcel: K => B, A => B, L => ~Mp](joint-values-3.md)
- [Joint values 4: Tr with not J, and B with not J](joint-values-4.md)
- [Joint values, fifth parcel: is N consistent with ~B?](joint-values-5.md)
- [Joint values, sixth part: K => L and K => N](joint-values-6.md)
- [Joint values 7: Al with L, and Al with V](joint-values-7.md)
- [Joint values, eighth parcel: F together with Tr, N, K, A](joint-values-8.md)
- [Joint values, ninth parcel: L with Borel's conjecture; L => ~Mp and Al => J](joint-values-9.md)
- [N: the 29 rows without both values](perfect-normality-17.md)
- [Perfect normality 23: attempts to repair ~L with SH in cells 4, 9 Q and in 1, 5 (power, plain)](perfect-normality-23.md)
- [Group A once more: N, a Souslin tree and Q-sets, with the Borel version BC*\_B](perfect-normality-24.md)
- [Perfect normality 25: L fails in 1 and 5, power and plain, without Souslin trees](perfect-normality-25.md)
- [Perfect normality 26: L fails in 4 Q S and 9 Q S (and in 4 plain S, 4 power S)](perfect-normality-26.md)
- [(PN) is kept by specialising an Aronszajn tree: an independent proof](perfect-normality-pn-aronszajn.md)
- [Running an iteration of L over L(H): what survives when 2^aleph1 becomes large](power-transfer.md)
- [Property B, thirteenth manuscript: a Souslin tree gives a countably tight compactum without G\_delta points; CH and a Souslin tree refute SA](property-B-13.md)
- [Property B, fourteenth manuscript: CH, a Souslin tree and hereditary normality](property-B-14.md)
- [Property B, proof side, tenth file: the S rows with a Q-set and without Cohen reals](property-B-proof-side-10.md)
- [Property I, twelfth part: s = c > aleph1, new approaches on both sides](property-I-12.md)
- [Property I without CH: further attempts on the proof side, and a ZFC construction from not CH](property-I-6.md)
- [Property V, fifth file: not V in cell 1 Q by the lead of property-V-4.md 2.4-2.13](property-V-5.md)
- [Martin's axiom at ℵ₁ and centred subsets of ccc posets](todorcevic-velickovic.md)

### Reports

- [Referee report on axioms-9.md: Theorem 9.1 (Tr in cells 11 and 11P with a Q-set) and Lemma R](axioms-check-17.md)
- [Report 27: a hostile reading of axioms-14.md (Tr in cell 10, all sections up to 7.10)](axioms-check-27.md)
- [Report 28: axioms-14.md section 7 (Tr in cell 10 by the poset MS)](axioms-check-28.md)
- [Report 29: axioms-14.md, sections 8 and 9 (Tr in cell 6B with an uncountable Q-set)](axioms-check-29.md)
- [Check of joint-values-2.md (second reader)](joint-values-check-2.md)
- [Referee report on joint-values-1.md, sections 8 and 9](joint-values-check-3.md)
- [Referee report on joint-values-1.md, section 12 (B => N refuted), and further values in the 2B Q T model of property-B-check-27.md](joint-values-check-4.md)
- [Check of joint-values-1.md, sections 14 and 15](joint-values-check-5.md)
- [Second reading of menger-alpha-8.md, section 8, with a further attempt at Mp in group B](menger-alpha-check-8.md)
- [Referee report on perfect-normality-14.md, section 1: posets which keep every compact L-space](perfect-normality-check-15.md)
- [Referee report on perfect-normality-24.md, and on the corrections in perfect-normality-21.md; the open question](perfect-normality-check-30.md)
- [Check 31: perfect-normality-15.md, section 2 (N with a Q-set and a Souslin tree, cells 9 and 4)](perfect-normality-check-31.md)
- [Referee report on perfect-normality-23.md, section 6 (cells 1 and 5, plain, no Souslin tree)](perfect-normality-check-32.md)
- [Referee report on perfect-normality-25.md: L fails in 1 and 5, power and plain, without Souslin trees](perfect-normality-check-33.md)
- [Second reading of perfect-normality-24.md, 6.12 (Theorem E) and 6.15](perfect-normality-check-34.md)
- [Referee report on perfect-normality-26.md (L fails in 4 Q S, 9 Q S, 4 plain S, 4 power S)](perfect-normality-check-35.md)
- [Referee report on property-B-proof-side-12.md, with a reduction for the lead](property-B-check-24.md)
- [Referee report on property-B-12.md, sections 1.1, 2, 5.2, and on (M1), (M2)](property-B-check-25.md)
- [Referee report on property-B-12.md, sections 9-13, 16, 17](property-B-check-26.md)
- [Referee report on property-B-proof-side-12.md, section 7 (second round)](property-B-check-27.md)
- [Referee report on property-B-check-27.md, sections 3 and 4: a universe in the row 2B Q T with SA, J, B](property-B-check-28.md)
- [Referee report on property-B-13.md: Theorems 1 and 2](property-B-check-29.md)
- [Referee report on property-B-12.md, sections 20-22 and 26 (exact row 11P Q T), then 27 and 28](property-B-check-30.md)
- [Referee report on the repairs 2.2, 4.2, 1.2 (third point) and 4.4 of property-B-check-30.md](property-B-check-31.md)
- [Referee report on property-B-14.md (1.1, 1.2, 3.1) and on the requirement added in property-B-proof-side-12.md, 8.2/8.3](property-B-check-32.md)
- [Referee report on property-B-12.md, sections 32 and 34, and on joint-values-3.md, 1.3, 2.2 (a), 2.5](property-B-check-33.md)
- [Second reading of Lemma M (property-B-check-31.md, 1.1) and of HS and T5 (property-B-check-25.md, section 4)](property-B-check-34.md)
- [Referee report on property-B-13.md, sections 8 and 9](property-B-check-35.md)
- [Referee report on property-B-12.md, sections 36 and 37.1-37.4](property-B-check-36.md)
- [Fifth check of property B: property-B-4.md, section D, and C.11.11, C.11.12, C.11.14](property-B-check-5.md)
- [Property I, check 14: second part of property-I-11.md (11-A to 11-F, 8.2, 8.4, 9.3)](property-I-check-14.md)
- [Property I, check 15: property-I-10.md, section 11, and the literature](property-I-check-15.md)
- [Property I, check 16: statements of property-I-12.md](property-I-check-16.md)

### Plans for Lean

- [Lean plan for the rows of property-B-8.md (not A, not B)](b8-lean-plan.md)
- [Lean plan for 2 power T and 2 plain T: the interface between the three parts](eight-lean-plan.md)
- [Lean plan: I false with s = b = c = aleph2 and cov(M) = aleph1](i-fails-lean-plan.md)
- [K in Lean: plan](k-lean-plan.md)
- [Lean plan: L fails in cell 7, plain S](l-cell7-lean-plan.md)
- [Lean plan: L fails without a Souslin tree (cells 11, 11P; power S, plain S, Q S)](l-fails-lean-plan.md)
- [Lean plan: ladder uniformisation (UL) in the rows of normality.md, Theorem 11](ladder-lean-plan.md)
- [~B in the S rows of cells 5, 7, 8 in Lean: the plan](ml-b-lean-plan.md)
- [N in Lean: plan for the 41 rows](n-rows-lean-plan.md)
- [Lean plan: N with a Q-set and a Souslin tree (cells 9 and 4)](n-souslin-lean-plan.md)
- [Lean plan: trivial automorphisms in cell 10 with nearly fair measures (MS)](tr-cell10-lean-plan.md)
- [Lean plan: trivial automorphisms in cell 6B with an uncountable Q-set (rows T and S)](tr-cell6BQ-lean-plan.md)

### Unfinished Lean work

[What is unfinished, and the next step for each part](../universe-unfinished.md); the [working notebooks](notebooks/) hold the details.

These notes were written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
