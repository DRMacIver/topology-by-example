/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Localization
public import TopologyByExample.Forcing.Capture.Frame.Events.Borel

/-!
# Default letters outside a cone

Away from the given cone use a fixed ground choice of one letter
in each nonempty section. This preserves the word property even
for names built in a particular generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRead

open TransitiveModel CaptureTraces CaptureLists CaptureVertices
open CaptureTransport CaptureEvents PartitionForcing
open Capture.Trace (Alphabet Budget)
open Filter (atTop)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {c : ℕ → ℕ}

/-- A fixed choice of letter at each occupied position. -/
theorem defaults (ha : Alphabet M.carrier Y H) :
    ∃ Z ∈ M.carrier, ∀ j, (∃ y, ZFSet.pair j y ∈ H) →
      ∃! y, ZFSet.pair j y ∈ H ∧ ZFSet.pair j y ∈ Z := by
  have hh := ha.mem
  have hd : Definable2 M.carrier fun j y ↦ ZFSet.pair j y ∈ H := by zfdef
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable (dom_mem hh) ha.values hd
    fun j hj ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hj
      exact ⟨y, (ZFSet.pair_mem_prod.mp (ha.sub hy)).2, hy⟩
  exact ⟨f, hf, fun j h ↦ ⟨_, ⟨he j (mem_dom.mpr h), graph hff (mem_dom.mpr h)⟩,
    fun _ h ↦ (apply_eq_of_mem (isFunction_of_isFunc hff) h.2).symm⟩⟩

/-- The event that the generic filter omits the specified condition. -/
def outside (P : ForcingPoset M.carrier) (T p : ZFSet.{u}) :=
  opposite P T (mask (cone P p) T (ZFSet.prod P.P T))

/-- Interpret the mask as a conjunction with membership in the filter. -/
theorem masked (hG : IsGeneric P G) (hp : p ∈ P.P) (he : Code P T E) :
    Happens (mask (cone P p) T E) G t ↔ p ∈ G ∧ Happens E G t := by
  rw [happens_mask hG.toIsFilter (region_cone hp) he]
  exact and_congr_left' ⟨fun ⟨_, h, hc⟩ ↦ hG.upward h hp (ZFSet.mem_sep.mp hc).2,
    fun h ↦ ⟨p, h, ZFSet.mem_sep.mpr ⟨hp, .refl hp⟩⟩⟩

/-- Interpretation of the complementary event. -/
theorem outside_iff (hG : IsGeneric P G) (hp : p ∈ P.P) (hT : T ∈ M.carrier) (ht : t ∈ T) :
    Happens (outside P T p) G t ↔ p ∉ G := by
  have hc := const_code P hT (fun _ h ↦ h : T ⊆ T)
  rw [outside, happens_opposite hT (mask_code hT (region_cone hp) hc) hG ht,
    masked hG hp hc, happens_const hG.toIsFilter, and_iff_left ht]

/-- The complementary event is Borel. -/
theorem outside_borel (hp : p ∈ P.P) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) :
    Borel P X m (outside P (tuples M.carrier X m) p) := by
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have he := mask_code ht (region_cone hp) (const_code P ht (fun _ h ↦ h))
  refine Borel.of_happens (opposite_code P ht he.mem) hx hm (fun G hG ↦ ?_)
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  refine (Test.const (hs hx) (trans omega_mem hm) (p ∉ G)).of_iff fun t ht' ↦ ?_
  rw [tuples_ext hs hx hm] at ht'
  exact (outside_iff hG hp ht ht').symm

end TopologyByExample.Forcing.CaptureRead
