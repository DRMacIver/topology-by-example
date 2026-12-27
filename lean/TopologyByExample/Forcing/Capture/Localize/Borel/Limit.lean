/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Borel.Failure
public import TopologyByExample.Forcing.Capture.Localize.Borel.Support

/-!
# Borel projection at limit stages

We use induction on the name of the Borel test, establishing the
result simultaneously at all earlier cuts. Immediate answers to
the members of a countable family are thus already Borel at each
of the cuts used to solve the recurrence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorel

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L y z v c x U : ZFSet.{u}}
  {G : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}

/-- Forcing equivalence on individual tuples transfers the Borel property. -/
theorem borel_congr {P : ForcingPoset M.carrier} (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (he : Borel P X m E)
    (hf : Code P (tuples M.carrier X m) F)
    (h : ∀ G, IsGeneric P G → ∀ t ∈ tuples M.carrier X m, Happens E G t ↔ Happens F G t) :
    Borel P X m F := by
  refine Borel.of_happens hf hx hm fun G hg ↦ (he.happens hx hm hg).of_iff fun t ht ↦ ?_
  have hs : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension _ hg.one_mem
  rw [tuples_ext hs hx hm] at ht
  exact h G hg t ht

/-- Assumptions for a limit of stages. -/
structure Earlier (K : C.Iter f δ) (X m : ZFSet.{u}) : Prop where
  /-- The upper cut is a limit. -/
  limit : ∀ j ∈ δ, insert j j ∈ δ
  /-- Countable chain condition of the patterns. -/
  ccc : HasCCC M.carrier (C.sys.poset C.sys.coords)
  /-- The space of parameters. -/
  vertices : X ∈ M.carrier
  /-- Arity of the tuples. -/
  arity : m ∈ ZFSet.omega
  /-- Trace chain condition at all earlier cuts. -/
  trace : ∀ j, ∀ hj : j ∈ δ, ∀ G, ∀ hg : IsGeneric (K.stage _ hj).augmented G,
    TraceCCC (M.extend _ hg).carrier X
  /-- Preservation on shorter segments. -/
  projects : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ hk : k ∈ δ, k ⊆ j →
    Projects (K.stage _ hk) (K.stage _ hj) X m

/-- The event has Borel projections all the way down. -/
def AllCuts (K : C.Iter f δ) (X m E : ZFSet.{u}) :=
  ∀ j, ∀ hj : j ∈ δ,
    Borel (K.stage _ hj).augmented X m (C.rho f j δ (tuples M.carrier X m) E)

namespace Earlier

variable {B : C.Built R Z d f δ} (H : Earlier B.iter X m)
include H

/-- Countable joins at a limit are computed by the least closed Borel array. -/
theorem join (hd : D ∈ M.carrier) (hc : IsCountableIn M.carrier D)
    (he : ∀ F ∈ D, Borel B.iter.augmented X m F)
    (hp : ∀ F ∈ D, AllCuts B.iter X m F) : AllCuts B.iter X m (ZFSet.sUnion D) := by
  intro i hi
  have I := B.iter.stage _ hi
  have hx := H.vertices
  have hm := H.arity
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have hF (F) (h : F ∈ D) := (he F h).toCode
  obtain ⟨U, hu, hs, hcnt, hsup⟩ := common_support ht hd hc fun F h ↦
    supported H.ccc (cylinders_basis hx (trans omega_mem hm)) (he F h)
  obtain ⟨x, h, hu⟩ := exists_cuts B.iter.mem B.iter.ord H.limit hi hu hs hcnt
  obtain ⟨A, ha⟩ := solve (laws B.iter h internal_id H.ccc hx hm hd hc H.trace H.projects hp)
  have h₀ : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  have hfirst : (orders B.iter h).poset ∅ h₀ = I.augmented := by
    have h' := h.first
    subst i
    rfl
  have hb := ha.good _ h₀
  rw [hfirst] at hb
  refine borel_congr hx hm hb (I.rho_code B.iter ht (sUnion_mem hd)) fun G hg t ht' ↦
    ⟨?_, complete B I (B.iter.ord.isTransitive _ hi) H.ccc hF ha hu hsup ht' hg⟩
  have hg' : IsGeneric ((orders B.iter h).poset ∅ h₀) G := by rwa [hfirst]
  have hv := sound B H.ccc hF ha _ h₀ G hg' _ ht'
  simp only [h.first] at hv
  exact hv

/-- Induction on the upper name. -/
theorem allCuts (he : Borel B.iter.augmented X m E) : AllCuts B.iter X m E := by
  have hx := H.vertices
  have hm := H.arity
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ hx _ hv
  refine he.induction (B.iter.prod_tail_ccc H.ccc) (cylinders_basis hx hv) ?_ ?_ ?_
    (fun _ hd ↦ join (B := B) H hd) ?_
  · intro A ha j hj
    have I := B.iter.stage _ hj
    have ha' := trans (cylinders_mem _ hx _ hv) ha
    refine Borel.of_happens (I.rho_code B.iter ht (prod_mem B.iter.augmented.P_mem ha'))
      hx hm fun G hg ↦ ?_
    have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    have ha'' : A ∈ cylinders (M.extend _ hg).carrier X m := by
      rwa [cylinders_ext hs hx hm]
    have hm' := hs hv
    refine (Test.of_borel (hs hx) hm' (cylinder_borel (hs hx) hm' ha'')).of_iff fun t ht' ↦ ?_
    rw [tuples_ext hs hx hm] at ht'
    exact (I.rho_const B.iter hg ht').symm
  · intro D hd F hf ih j hj
    have I := B.iter.stage _ hj
    refine Borel.of_happens (I.rho_code B.iter ht (mask_code ht hd hf.toCode).mem) hx hm
      fun G hg ↦ ?_
    have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    refine ((Test.const (hs hx) (hs hv) (Happens (C.region f j δ D) G ∅)).and
      ((ih j hj).happens hx hm hg) (hs hx) (hs hv)).of_iff fun t ht' ↦ ?_
    rw [tuples_ext hs hx hm] at ht'
    exact (I.rho_mask B.iter (B.iter.ord.isTransitive _ hj) hg ht ht' hd hf.toCode).symm
  · intro F hf ih j hj
    have I := B.iter.stage _ hj
    refine Borel.of_happens (I.rho_code B.iter ht (opposite_code B.iter.augmented ht hf.mem).mem)
      hx hm fun G hg ↦ ?_
    have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    refine ((ih j hj).happens hx hm hg).not (hs hx) (hs hv) |>.of_iff fun t ht' ↦ ?_
    rw [tuples_ext hs hx hm] at ht'
    exact (B.rho_opposite I (B.iter.ord.isTransitive _ hj) H.ccc ht ht' hf.toCode hg).symm
  intro F hf hh ih j hj
  have I := B.iter.stage _ hj
  refine borel_congr hx hm (ih j hj) (I.rho_code B.iter ht he.mem) fun G hg t ht' ↦ ?_
  exact (I.rho_same B.iter (B.iter.ord.isTransitive _ hj) hg ht ht' he.toCode hf.toCode hh).symm

end Earlier

end TopologyByExample.Forcing.CaptureBorel
