/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Alternatives
public import TopologyByExample.Forcing.Internal.Language.Operations
public import TopologyByExample.Forcing.Logic.Alternatives

/-!
# Three alternatives on a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

open MembershipModel.Topology

variable {w x y n X Y A B τ U V g f D : Obj M}

theorem adherentImage (hf : (view M).Maps w X f) (ha : A ⊆ w) :
    AdherentImage (view M) τ f A x ↔ Internal.AdherentImage τ.val f.val A.val x.val :=
  all_mem fun _ _ ↦ imp_congr mem (ex_mem fun _ hn ↦ valueIn hf (ha _ hn))

theorem betaSequence (hf : (view M).Maps (omega M) X f) :
    BetaSequence (view M) (omega M) X τ f ↔ Internal.BetaSequence M X.val τ.val f.val := by
  refine all_sub fun A ha ↦ all_mem fun _ _ ↦ imp_congr (adherentImage hf ha) ?_
  simp only [difference_iff, exists_eq_left]
  exact not_congr (adherentImage hf (fun _ hn ↦ (ZFSet.mem_sdiff.mp hn).1))

theorem countablePiCharacter :
    CountablePiCharacter (view M) (omega M) τ x ↔ Internal.CountablePiCharacter M τ.val x.val :=
  ex_sub fun _ _ ↦ and_congr countable (and_congr (all_mem fun _ _ ↦ nonempty)
    (all_mem fun _ _ ↦ imp_congr mem (ex_mem fun _ _ ↦ included)))

theorem injectiveOn (hf : (view M).Maps w X f) : InjectiveOn (view M) w f ↔
    ∀ n ∈ w.val, ∀ k ∈ w.val, apply f.val n = apply f.val k → n = k :=
  all_mem fun _ hn ↦ all_mem fun _ hk ↦ (at_iff hf hn).trans ((at_iff hf hk).trans
    (imp_congr Subtype.ext_iff Subtype.ext_iff))

theorem nontrivialSequence : NontrivialSequence (view M) (omega M) X τ ↔
    Internal.NontrivialSequence M X.val τ.val :=
  ex_maps (a := omega M) fun _ hf ↦ ex_mem fun _ _ ↦ and_congr (injectiveOn hf)
    (along hf fun _ h ↦ h)

theorem i_iff : I (view M) ↔ Internal.I M :=
  exists_naturals.trans (spaces fun _ _ _ ↦ imp_congr (not_congr finite)
    (imp_congr compact (imp_congr hausdorff
      (or_congr (ex_maps (a := omega M) fun _ hf ↦ betaSequence hf)
        (or_congr (ex_mem fun _ _ ↦ countablePiCharacter) nontrivialSequence)))))

end TopologyByExample.Forcing.Language
