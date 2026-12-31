# Illustrated working notes

[Further arguments](../README.md) · [Finite checks](../checks/README.md)

These expositions develop particular arguments far enough to see where the hypotheses enter. Several are proposals, including the uniform estimates for surfaces and the projection threshold for the Koch arc. Follow the last column to the related arguments, qualifications and checks. None of these expositions is a journal paper.

| Source | Subject | Related notes |
| --- | --- | --- |
| [Large oscillations at zero entropy](arcs.tex) | Counting disjoint subarcs of a fixed minimum diameter | [111](../arguments/111.md) |
| [Finding the diagonal](triangle.tex) | Recognizing a minimal dynamical system from its unordered square under several additional hypotheses | [143](../arguments/143.md) |
| [Two fixed poles and a rotating sphere](poles.tex) | Simultaneous conjugacy to rotations with two common poles and an obstruction at one common pole | [211](../arguments/211.md) |
| [Commuting maps of the torus](directions.tex) | Joint minimality and weak mixing in every direction | [218](../arguments/218.md) |
| [Reconstructing a flat three-torus](three.tex) | Recovering the lattice from the law of one random distance | [240](../arguments/240.md) |
| [Distances on flat tori](tori.tex) | A local matching construction with a global obstruction | [240](../arguments/240.md) |
| [Arithmetic and the shadow of a Koch arc](koch.tex) | A proposed threshold in terms of the irrationality exponent of a projection | [242](../arguments/242.md) |
| [Dimension and Lipschitz-free spaces](dimension.tex) | An obstruction to linear embeddings of Lipschitz-free spaces | [250](../arguments/250.md) |
| [Preserving area at linear cost](surface.tex) | A proposed construction using two pants decompositions, with a constant for each closed genus | [311](../arguments/311.md) |
| [What distortion two remembers about a manifold](cutting.tex) | A proposed classification in dimensions two and three | [312](../arguments/312.md) |
| [Isometries of compact Wasserstein spaces](wasserstein.tex) | Recognizing the base and testing the action on two-point probabilities | [319](../arguments/319.md) |
| [How close must vertices of an inscribed polyhedron be?](spacing.tex) | An exponential obstruction to separation in simplicial three-polytopes | [337](../arguments/337.md) |
| [A transport for doubling measures](heat.tex) | Power bounds and a continuous choice of homeomorphisms | [343](../arguments/343.md) |
| [Recovering a boundary from its Lipschitz-free space](boundary.tex) | A rigidity argument using contact points of interior balls | [347](../arguments/347.md) |
| [How long can two trees look alike?](branches.tex) | Separate laws of the cost of connecting uniform samples, and two obstructions to reconstructing the tree | [350](../arguments/350.md) |
| [The first difference between two trees](shield.tex) | Metric trees with identical low moments at all sample sizes and an exact first difference | [350](../arguments/350.md) |

## Building a copy

The [builder](build.py) draws the figures with Python and ReportLab, then runs `pdflatex` with shell escape disabled in a temporary directory. It copies just the PDFs into the directory you name. A Python 3.10 or later installation with ReportLab and a TeX Live installation with the recommended LaTeX and font packages suffice here. The shared [preamble](form.tex) uses Palatino and Helvetica. For labels in figures the builder embeds Liberation Sans when it is installed in the usual Debian location.

From the repository root, give an output directory followed by any source names you want, without `.tex`. Omitting the names builds all sixteen notes.

```sh
python3 notes/frontier-mathematics/appendix/illustrated/build.py /tmp/topology-notes triangle poles
python3 notes/frontier-mathematics/appendix/illustrated/build.py /tmp/topology-notes
```

The figures and PDFs are local build products. The project website and the Lean build do not depend on this toolchain.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
