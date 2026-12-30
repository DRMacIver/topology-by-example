/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileDIA

/-!
# Projective groups with the usual topology on the space of codes

In Questions 22(a) and 22(b) of Hrušák and Shibakov, the spaces are Hausdorff.
Projectivity refers to the family of open sets coded in ordinary Baire space, regardless
of the group topology. The two versions below isolate these requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologicalSpace
open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Resolved.ProfileSlalom

namespace TopologyByExample.OpenProblems.BaireCodingQuestions

/-- The Definable Ideal Axiom for countable Hausdorff spaces with projective families of
open sets, using the standard Baire topology on the codes. -/
def HausdorffDefinableIdealAxiom : Prop :=
  ∀ t : TopologicalSpace ℕ, @T2Space ℕ t → BaireProjective t → Dichotomy t

/-- Under the Definable Ideal Axiom, must a remotely sequential projective countable
Hausdorff group be first countable or a `k_ω`-space?
[qagt-v41n1-p29-hrusak, Question 22(a), p. 14] -/
def RemotelySequentialGroup : Prop :=
  HausdorffDefinableIdealAxiom → ∀ (_ : Group ℕ) (t : TopologicalSpace ℕ),
    @IsTopologicalGroup ℕ t _ → @T2Space ℕ t → BaireProjective t →
    @IsRemotelySequentialSpace ℕ t →
    @FirstCountableTopology ℕ t ∨ @IsKOmegaSpace ℕ t

/-- Under the Definable Ideal Axiom, must a strongly groomed projective countable
Hausdorff group be first countable or have a `k_ω` sequential coreflection?
[qagt-v41n1-p29-hrusak, Question 22(b), p. 14] -/
def StronglyGroomedGroup : Prop :=
  HausdorffDefinableIdealAxiom → ∀ (_ : Group ℕ) (t : TopologicalSpace ℕ),
    @IsTopologicalGroup ℕ t _ → @T2Space ℕ t → BaireProjective t →
    @IsStronglyGroomedSpace ℕ t →
    @FirstCountableTopology ℕ t ∨ @IsKOmegaSpace ℕ (@seqCoreflectionTop ℕ t)

end TopologyByExample.OpenProblems.BaireCodingQuestions
