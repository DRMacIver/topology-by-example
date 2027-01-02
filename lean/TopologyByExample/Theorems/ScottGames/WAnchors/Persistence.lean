/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Pieces

/-!
# Persistence of a union of individually avoidable requirements

Every refinement contains a label whose profile omits the last token at
all sufficiently late cells. Each fixed starting index can be defeated by
a further refinement. This happens with the actual compact pieces and
windows in PR 3098.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

open PacketScott FirstCountableScott

/-- The closed requirement that the initial part of the nth pattern be present. -/
def demand (n : ℕ) : Set Y :=
  (up '' {x : Space | ¬has x.E n (sw n).first})ᶜ

theorem demand_closed (n : ℕ) : IsClosed (demand n) := by
  apply IsOpen.isClosed_compl
  apply Add.open_old
  have e : {x : Space | ¬has x.E n (sw n).first} =
      ⋃ z ∈ (sw n).first, {x : Space | (cell n, z) ∉ x.E} := by
    ext
    simp [has]
  rw [e]
  exact isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ open_miss _

theorem demand_iff (x : Space) (n : ℕ) :
    up x ∈ demand n ↔ has x.E n (sw n).first := by
  simp [demand, up]

/-- A further bound of positive height can enforce an arbitrarily high rank. -/
theorem large_rank (x : Space) (hx : 0 < x.ht) (a : Level) :
    ∃ w : Space, 0 < w.ht ∧ w ≤ x ∧ a < w.rk := by
  obtain ⟨t, ht, ht'⟩ := exists_between hx
  obtain ⟨b, hb⟩ := (x.strict ht').wide.strong_bound
  obtain ⟨d, hd⟩ := level_later fun _ ↦ max b a
  have ha : Below x.E d :=
    fun _ _ h ↦ (hb.below _ _ h).trans ((le_max_left b a).trans_lt (hd 0))
  exact ⟨label (x.strict ht') ha, ht, fun _ h ↦ Or.inr h, (le_max_right b a).trans_lt (hd 0)⟩

/-- We may prescribe the certificate on a limit along which the ranks escape. -/
theorem relabel {r : Piece W} (hr : r.Refines piece) {ι : Type}
    (f : Ultrafilter ι) (u : ι → Datum) (hu : ∀ i, up (copy (u i) True) ∈ r.carrier)
    (ha : ∀ a, ∀ᶠ i in (f : Filter ι), a < assigned (u i) True)
    {k b} (hk : Describes k b (limSet f (Datum.val ∘ u))) :
    ∃ v : Datum, up (copy v True) ∈ r.carrier ∧ v.cut = k := by
  have he : Good (limSet f (Datum.val ∘ u)) :=
    ⟨strict_lim f (Datum.val ∘ u) (fun i ↦ (u i).property.1),
      clean_limit f (Datum.val ∘ u) (fun i ↦ (u i).property.2.1),
      fun _ h ↦ Eventually.of_forall fun i ↦ (u i).property.2.2 h⟩
  let v := recording he hk
  have hc : Tendsto (fun i ↦ copy (u i) True) (f : Filter ι) (𝓝 (copy v True)) := by
    apply converges
    · exact fun _ h ↦ Eventually.of_forall fun _ ↦ h
    intro z hz
    have hm : ∀ᶠ i in (f : Filter ι), z ∉ (u i).val :=
      Ultrafilter.eventually_not.mpr fun h ↦ hz (Or.inr h)
    filter_upwards [hm, ha z.2.1] with i hi hi'
    exact fun h ↦ hi'.ne (Or.resolve_right h hi).2
  obtain ⟨C, hC, h⟩ := hr.closed
  refine ⟨v, h.symm ▸ (show up (copy v True) ∈ piece.carrier ∩ C from ?_), rfl⟩
  refine ⟨mem_image_of_mem _ (mem_range_self v), ?_⟩
  have ho : Continuous up := Add.continuous_old
  apply hC.mem_of_tendsto (ho.continuousAt.tendsto.comp hc)
  exact Eventually.of_forall fun i ↦
    (show up (copy (u i) True) ∈ piece.carrier ∩ C from h ▸ hu i).2

/-- Within every refinement there is a label certifying a tail. Use
finite demands at heights tending to zero, and let the ranks escape.
The membership limit need only have one suitable certificate. -/
theorem demand_many {r : Piece W} (hr : r.Refines piece) :
    ∃ v : Datum, up (copy v True) ∈ r.carrier ∧ ∃ N, tail N v := by
  obtain ⟨x, hx, he⟩ := bound_repr r
  obtain ⟨N, hn⟩ := eventually_atTop.mp (small hx)
  have step (i : ℕ × Level) : ∃ u : Datum, up (copy u True) ∈ r.carrier ∧
      i.2 < assigned u True ∧ ∀ n ∈ Finset.Icc N i.1, has u.val n (sw n).first := by
    obtain ⟨y, hy, hyx, hmy⟩ := force x hx (fun n ↦ (sw n).first) (fun n ↦ (sw n).yes)
      (Finset.Icc N i.1) fun n h ↦ hn _ (Finset.mem_Icc.mp h).1
    obtain ⟨w, hw, hwy, hl⟩ := large_rank y hy i.2
    have hle : SpecLE (up w) r.bound := he.symm ▸ Add.old_old.mpr
      (spec_iff.mpr (hwy.trans hyx))
    obtain ⟨z, hz, hzw⟩ := r.covers (up w) (mem_image_of_mem _ hw) hle
    obtain ⟨u, rfl⟩ := in_piece (hr.subset hz)
    have hb := spec_iff.mp (Add.old_old.mp hzw)
    refine ⟨u, hz, hl.trans_le (X.ranti hb), fun n h z hz ↦ ?_⟩
    exact (above_mem u _ n z).mp (hb (hwy (hmy n h z hz)))
  choose u hu ha hd using step
  let f := Ultrafilter.of (atTop : Filter (ℕ × Level))
  have far (a : Level) : ∀ᶠ i in (f : Filter (ℕ × Level)), a < assigned (u i) True := by
    apply Filter.Eventually.filter_mono (Ultrafilter.of_le _)
    exact (eventually_ge_atTop (0, a)).mono fun i hi ↦ hi.2.trans_lt (ha i)
  have hl : clean (limSet f (Datum.val ∘ u)) :=
    clean_limit f (Datum.val ∘ u) fun i ↦ (u i).property.2.1
  have hcut : Describes (some N) 0 (limSet f (Datum.val ∘ u)) := by
    intro n h
    apply hl.omit
    intro z hz
    apply Filter.Eventually.filter_mono (Ultrafilter.of_le _)
    exact (eventually_ge_atTop (n, address ⊥ ⊥ 0)).mono fun i hi ↦
      hd i n (Finset.mem_Icc.mpr ⟨h, hi.1⟩) z hz
  obtain ⟨v, hv, hv'⟩ := relabel hr f u hu far hcut
  exact ⟨v, hv, N, N, le_rfl, hv'⟩

/-- The union is seen by every refinement, even on passing to anchors. -/
theorem persists : piece.Persists (compatible {point none} (point none)) := by
  intro r hr
  obtain ⟨u, hu, hh⟩ := demand_many hr
  exact ⟨_, hu, point none, mem_singleton _, specLE_refl _, (point_iff _ u).mpr hh⟩

/-- A late cell can be forced to carry the last token. This can be done
below every possible current bound. -/
theorem avoid {r : Piece W} (hr : r.Refines piece) (N : ℕ) (K : Set Y) :
    ¬ r.Persists (compatible K (point (some N))) := by
  intro hp
  obtain ⟨x, hx, he⟩ := bound_repr r
  obtain ⟨n, hn, hq⟩ := ((eventually_ge_atTop N).and (small hx)).exists
  obtain ⟨w, hw, hwx, hmw⟩ := force x hx (fun m ↦ {(sw m).last}) (fun m ↦ possible_one _ _)
    {n} (fun m h ↦ (Finset.mem_singleton.mp h).symm ▸ hq)
  have hle : SpecLE (up w) r.bound := he.symm ▸ Add.old_old.mpr (spec_iff.mpr hwx)
  obtain ⟨s, hs, hse⟩ := r.restrict_bound (z := up w) (mem_image_of_mem _ hw) hle
  obtain ⟨y, hy, d, _, hd, hdy⟩ := hp s hs
  obtain rfl := Add.minimal hd
  obtain ⟨u, rfl⟩ := in_piece ((hs.trans hr).subset hy)
  have hsub := spec_iff.mp (Add.old_old.mp (hse ▸ s.below _ hy :
    SpecLE (up (copy u True)) (up w)))
  have hmiss : tail N u := (point_iff _ _).mp hdy
  exact hmiss.omit n hn ((above_mem u _ n _).mp
    (hsub (hmw n (Finset.mem_singleton_self _) _ (Finset.mem_singleton_self _))))

/-- The compatibility request defeats the exact strong-anchor lemma,
already for a singleton compact set and the entire ambient open. -/
theorem no_mark :
    ¬∃ a ∈ compatible (univ : Set Y) (point none), piece.Strong V a := by
  rintro ⟨a, ⟨d, _, hd, hda⟩, ha⟩
  obtain rfl := Add.minimal hd
  obtain ⟨u, rfl⟩ := in_piece ha.1.1
  obtain ⟨N, hN⟩ := (point_iff none u).mp hda
  obtain ⟨r, hr, _, hp⟩ := ha.2 N _ (level_mem N) ((point_iff _ _).mpr hN)
    univ isOpen_univ (mem_univ _)
  exact avoid hr N _ hp

theorem failure :
    DSpace Y ∧ ScottTopologySpace Y ∧ LocallyCompactSpace Y ∧
    FrechetUrysohnSpace Y ∧ SequentialSpace Y ∧
    ∃ (Z T : Window Y) (P : Piece Z) (d : Y),
      P.Persists (compatible {d} d) ∧ ¬∃ a ∈ compatible (univ : Set Y) d, P.Strong T a :=
  ⟨inferInstance, inferInstance, local_Y, inferInstance, inferInstance,
    W, V, piece, point none, persists, no_mark⟩

end TopologyByExample.WAnchors
