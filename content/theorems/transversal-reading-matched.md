---
name: 'Nine, ten and eleven joint profiles at the same seven cardinal values'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.matched
---
## Statement

Consider the [joint profiles](transversal-spectrum.md) of the
five $\alpha$-properties and the full and partial transversal
dichotomies at points of topological spaces. Number the profiles
as in the [table of eleven](transversal-eleven-profiles.md).

| Hypotheses | Profiles realised | Number |
| --- | --- | --- |
| [Laver principles](../axioms/laver-principles.md) and $\mathfrak c=\aleph_2$ | Rows 1 and 4 through 11 | 9 |
| [Five assertions from the string iteration](alpha-hitting-strings.md) | All rows except 2 | 10 |
| [Four hypotheses on localisation and cardinal numbers](transversal-directed-family.md), the [reading hypothesis](transversal-reading-codes.md) and $\mathfrak s=\aleph_1$ | All rows | 11 |

For each line both of the following assertions hold.

* A closed first-order sentence expressing the hypotheses in
  the ambient universe is satisfied by a countable transitive
  model of ZFC.
* In the ambient universe the hypotheses imply that the profiles
  realised are exactly those indicated, with the stated count,
  and that the [seven cardinal values](transversal-reading-cardinals.md)
  are
  $$
   \mathfrak p=\mathfrak t=\mathfrak h=\mathfrak s=\aleph_1,
   \qquad
   \mathfrak b=\mathfrak d=\mathfrak c=\aleph_2 .
  $$

## Proof

*The hypotheses in models.* For the first line use the
[model obtained by iterating Laver forcing](transversal-reading-laver.md).
For the second use the [model from the string iteration](alpha-hitting-certificate.md).
For the third use the [model obtained by adding random reals](transversal-reading-random.md).
Each construction gives a single sentence and a model for all the
hypotheses of its line.

*The seven values.* Work now in the ambient universe. Each line
assumes $\mathfrak c=\aleph_2$ and $\aleph_1<\mathfrak b$.
In the first line [small $\omega$-hitting subfamilies](transversal-reading-hitting.md)
give $\mathfrak s=\aleph_1$. In the second this follows from
[small $\omega$-splitting subfamilies of nonmeagre families](transversal-reading-nonmeagre.md).
In the third the splitting equality is assumed directly. These
three cardinal conditions [give all seven values](transversal-reading-cardinals.md).

*The exact profiles.* The Laver principles give
[exactly nine profiles](transversal-profile-bounds.md), so these
are the [nine unconditional ones](transversal-nine-profiles.md).
The five assertions in the second line give
[exactly the ten profiles omitting row 2](alpha-hitting-ten.md).
In the third line the four hypotheses and reading already give
[the entire table](transversal-reading-eleven.md). $\blacksquare$
