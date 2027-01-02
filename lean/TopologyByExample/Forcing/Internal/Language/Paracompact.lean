/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Paracompact
public import TopologyByExample.Forcing.Internal.Language.Operations
public import TopologyByExample.Forcing.Internal.Language.Separation
public import TopologyByExample.Forcing.Logic.Paracompact

/-!
# Refinements on a transitive model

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

variable {I J : Obj M}

theorem indexedCover (hf : (view M).Maps I (power X) f) :
    IndexedCover (view M) X τ I f ↔ Internal.IndexedCover X.val τ.val I.val f.val :=
  and_congr (all_mem fun _ hi ↦ (at_iff hf hi).trans mem)
    (all_mem fun _ _ ↦ ex_mem fun _ hi ↦ (at_iff hf hi).trans mem)

theorem locallyFiniteFamily (hf : (view M).Maps I (power X) f) :
    LocallyFiniteFamily (view M) (omega M) X τ I f ↔
      Internal.LocallyFiniteFamily M X.val τ.val I.val f.val :=
  all_mem fun _ _ ↦ ex_mem fun _ _ ↦ and_congr mem (ex_finite fun _ _ ↦
    all_mem fun _ hi ↦ (at_iff hf hi).trans (imp_congr (ex_mem fun _ _ ↦ mem) mem))

theorem refines (hf : (view M).Maps I (power X) f) (hg : (view M).Maps J (power X) g) :
    Refines (view M) J g I f ↔ ∀ j ∈ J.val, ∃ i ∈ I.val, apply g.val j ⊆ apply f.val i :=
  all_mem fun _ hj ↦ ex_mem fun _ hi ↦ (at_iff hg hj).trans ((at_iff hf hi).trans included)

theorem paracompact :
    Paracompact (view M) (omega M) X τ ↔ Internal.Paracompact M X.val τ.val :=
  all fun _ ↦ all_subsets fun _ hf ↦ imp_congr (indexedCover hf)
    (ex fun _ ↦ ex_subsets fun _ hg ↦ and_congr (indexedCover hg)
      (and_congr (locallyFiniteFamily hg) (refines hf hg)))

/-- The traces on Y of opens in τ. -/
abbrev subspace (τ Y : Obj M) : Obj M :=
  ⟨Internal.subspaceOpens M τ.val Y.val, Internal.subspaceOpens_mem τ.property Y.property⟩

theorem mem_subspace : V ∈ subspace τ Y ↔ ∃ U ∈ τ, Intersection (view M) U Y V :=
  (Internal.mem_subspaceOpens τ.property Y.property).trans
    (ex_mem fun _ _ ↦ intersection_iff.trans Subtype.ext_iff).symm

theorem subspace_iff : Subspace (view M) τ Y V ↔ V = subspace τ Y :=
  ⟨fun h ↦ ext fun x ↦ (h x).trans mem_subspace.symm, by
    rintro rfl
    exact fun _ ↦ mem_subspace⟩

theorem hereditarilyParacompact : HereditarilyParacompact (view M) (omega M) X τ ↔
    Internal.HereditarilyParacompact M X.val τ.val := by
  refine all_sub fun _ _ ↦ ?_
  simp only [subspace_iff, exists_eq_left]
  exact paracompact

theorem corsonFamily (hf : (view M).Maps I (power X) f)
    (hg : (view M).Maps I (power X) g) :
    CorsonFamily (view M) (omega M) X τ I f g ↔
      Internal.CorsonFamily M X.val τ.val I.val f.val g.val := by
  refine and_congr (all_mem fun _ hi ↦ (at_iff hf hi).trans ((at_iff hg hi).trans
    (and_congr closed (and_congr mem included)))) (and_congr ?_ ?_)
  · exact all_mem fun _ _ ↦ ex_sub fun _ _ ↦ and_congr countable (all_mem fun _ hi ↦
      (at_iff hg hi).trans (imp_congr mem mem))
  exact all_mem fun _ _ ↦ all_mem fun _ _ ↦ imp_congr (not_congr Subtype.ext_iff)
    (ex_mem fun _ hi ↦ (at_iff hf hi).trans ((at_iff hg hi).trans
      (or_congr (and_congr mem (not_congr mem)) (and_congr mem (not_congr mem)))))

theorem hasCorsonFamily : HasCorsonFamily (view M) (omega M) X τ ↔
    Internal.HasCorsonFamily M X.val τ.val :=
  ex fun _ ↦ ex_subsets fun _ hf ↦ ex_subsets fun _ hg ↦ corsonFamily hf hg

theorem hp_iff : Hp (view M) ↔ Internal.Hp M :=
  exists_naturals.trans (spaces fun _ _ _ ↦ imp_congr compact (imp_congr hausdorff
    (imp_congr completelyNormal (imp_congr hasCorsonFamily hereditarilyParacompact))))

end TopologyByExample.Forcing.Language
