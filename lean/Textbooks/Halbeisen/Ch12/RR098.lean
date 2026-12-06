/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen, Related Result 98: partition regularity of matrices

This file records the claims of the Related Result on partition regular matrices. The notion itself is the
glossary predicate `IsPartitionRegularMatrix`, which covers finite and infinite matrices with rational entries
whose rows have finitely many non-zero entries, and asks for positive monochromatic solutions. The book's text
includes a definition, examples from Ramsey theory, and remarks on the state of knowledge; only one of its
claims has formal content here, namely that the single-row matrix with entries `1`, `1`, `-1` is partition
regular. The book identifies this with Schur's theorem, which is item 4.4 and is not restated in this file.

The van der Waerden remark is not formalised, because the matrix it refers to is not specified in the book.
The remarks on the state of knowledge and the survey references are not claims with formal content.

The solutions are required to have positive entries, as the glossary predicate states. Without this the zero
vector would solve every matrix equation, so the convention is a degenerate-case hypothesis, which the
glossary records; it is not added here.

Nothing in this file is proved: the Related Result is a cited claim, and its statement is the only content.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The one-row matrix with entries `1`, `1`, `-1`, indexed by a single row and three columns. -/
def schurMatrix : Fin 1 → Fin 3 → ℚ := ![![1, 1, -1]]

/-- Halbeisen, Related Result 98. The matrix with the single row `(1, 1, -1)` is partition regular, in the sense
of the glossary predicate `IsPartitionRegularMatrix`. The book presents this as the content of Schur's
theorem. -/
def RelatedResult.schur_matrix_partition_regular : Prop :=
  IsPartitionRegularMatrix schurMatrix

end Halbeisen
