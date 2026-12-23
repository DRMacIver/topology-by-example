/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Dense

/-!
# Extension by a tree stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X a b c x t s T E F Y S L D : ZFSet.{u}}

namespace Link

variable {I : C.Iter f (insert j j)} (B : Link I U X)

/-- The filter of regions induced by a successor generic. -/
def branches (hh : IsGeneric I.poset H) : Set ZFSet.{u} :=
  (B.dense (I.prev_generic hh)).image H

/-- Genericity of the region filter over the prefix extension. -/
theorem generic (hh : IsGeneric I.poset H) :
    IsGeneric (B.system (I.prev_generic hh)).poset (B.branches hh) :=
  (B.dense (I.prev_generic hh)).image_generic (I.quotient_generic I.prev (sub_succ j) hh)

/-- The successor extension agrees with the iterated extension. -/
theorem extension (hh : IsGeneric I.poset H) :
    (M.extend _ hh).carrier =
      ((M.extend _ (I.prev_generic hh)).extend _ (B.generic hh)).carrier :=
  (I.quotient_extension I.prev (sub_succ j) hh).trans
    ((B.dense (I.prev_generic hh)).extension (I.quotient_generic I.prev (sub_succ j) hh))

include B in
/-- The tree stage preserves all countable subsets of prefix sets. -/
theorem fixed (hh : IsGeneric I.poset H) :
    CaptureStart.FixedCounts (M.extend _ (I.prev_generic hh)).carrier (M.extend _ hh).carrier := by
  rw [B.extension hh]
  exact (B.system (I.prev_generic hh)).fixed (B.generic hh)

/-- Test membership by reading the last region in the prefix extension. -/
theorem mem_iff (hh : IsGeneric I.poset H) (hp : C.Valid (insert j j) p) :
    p ∈ H ↔ restrict p j ∈ C.project j H ∧
      lastRegion M (C.project j H) X j p ∈ B.branches hh := by
  have hg := I.prev_generic hh
  have he := (B.dense hg).inverse_image (I.quotient_generic I.prev (sub_succ j) hh)
  have h : p ∈ H ↔ p ∈ (B.dense hg).inverse (B.branches hh) := by
    unfold branches
    rw [he]
  rw [h]
  change p ∈ (I.quotient I.prev hg).P ∧ _ ↔ _
  rw [I.mem_quotient I.prev hg]
  exact and_congr_left fun _ ↦ ⟨And.right, fun h ↦ ⟨hp, h⟩⟩

/-- Membership when the last tag is given explicitly. -/
theorem push_mem_iff (hh : IsGeneric I.poset H) (hp : C.Valid j p)
    (he : e ∈ entries M.carrier true) :
    push j p e ∈ H ↔ p ∈ C.project j H ∧ val (C.project j H) (apply X e) ∈ B.branches hh := by
  rw [B.mem_iff hh (hp.push I.last_mem he), push_cut hp, last_push hp I.last_mem he]

/-- Assemble the successor generic from the prefix and region filters. -/
def assemble (hg : IsGeneric I.prev.poset G) (K : Set ZFSet.{u}) : Set ZFSet.{u} :=
  (B.dense hg).inverse K

/-- The assembled filter is generic. -/
theorem assemble_generic (hg : IsGeneric I.prev.poset G) (hk : IsGeneric (B.system hg).poset K) :
    IsGeneric I.poset (B.assemble hg K) :=
  I.from_quotient I.prev (sub_succ j) hg ((B.dense hg).inverse_generic hk)

/-- Projection of the assembled filter recovers the prefix filter. -/
theorem project_assemble (hg : IsGeneric I.prev.poset G) (hk : IsGeneric (B.system hg).poset K) :
    C.project j (B.assemble hg K) = G :=
  I.project_from_quotient I.prev (sub_succ j) hg ((B.dense hg).inverse_generic hk)

/-- Membership in the assembled filter. -/
theorem mem_assemble (hg : IsGeneric I.prev.poset G) :
    p ∈ B.assemble hg K ↔ C.Valid (insert j j) p ∧ restrict p j ∈ G ∧
      lastRegion M G X j p ∈ K := by
  change p ∈ (I.quotient I.prev hg).P ∧ _ ↔ _
  rw [I.mem_quotient I.prev hg, and_assoc]

/-- Reading the last coordinate recovers the region filter. -/
theorem branches_assemble (hg : IsGeneric I.prev.poset G) (hk : IsGeneric (B.system hg).poset K) :
    B.branches (B.assemble_generic hg hk) = K := by
  let A := B.assemble hg K
  have he : C.project j A = G := B.project_assemble hg hk
  have same (G' : Set ZFSet.{u}) (h' : IsGeneric I.prev.poset G') (e : G' = G) :
      (B.dense h').image A = (B.dense hg).image A := by subst G'; rfl
  have h' := same _ (I.prev_generic (B.assemble_generic hg hk)) he
  exact h'.trans ((B.dense hg).image_inverse hk)

/-- The assembled extension agrees with the two-step extension. -/
theorem assemble_extension (hg : IsGeneric I.prev.poset G) (hk : IsGeneric (B.system hg).poset K) :
    (M.extend _ (B.assemble_generic hg hk)).carrier =
      ((M.extend _ hg).extend _ hk).carrier := by
  have same (G' K' : Set ZFSet.{u}) (hg' : IsGeneric I.prev.poset G')
      (hk' : IsGeneric (B.system hg').poset K') (eg : G' = G) (ek : K' = K) :
      ((M.extend _ hg').extend _ hk').carrier = ((M.extend _ hg).extend _ hk).carrier := by
    subst G' K'
    rfl
  exact (B.extension (B.assemble_generic hg hk)).trans
    (same _ _ _ _ (B.project_assemble hg hk) (B.branches_assemble hg hk))

end Link


end TopologyByExample.Forcing.CaptureBranch
