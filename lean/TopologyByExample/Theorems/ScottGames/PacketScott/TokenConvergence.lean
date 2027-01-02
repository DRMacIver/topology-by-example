/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.PacketScott.TokenBasis

/-!
# Convergence in a packet grid

The two constructions share their topology, sequence and nonsobriety proof.
Only compactness of the neighbourhoods needs separate arguments. The sequence
of peaks adapts TopologyByExample.Spaces.HeDcpo.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.PacketScott

variable {R : Type} [LinearOrder R] {G : Grid R}

theorem converges {ι : Type} {f : Filter ι} {p : ι → X G} {x : X G}
    (ht : ∀ s < x.ht, ∀ᶠ i in f, s < (p i).ht)
    (hm : ∀ z ∉ x.E, ∀ᶠ i in f, z ∉ (p i).E) : Tendsto p f (𝓝 x) := by
  intro V hv
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨s, F, ⟨hs, ha⟩, h⟩ := basis ho hx
  change ∀ᶠ i in f, p i ∈ V
  filter_upwards [ht _ hs, (eventually_all_finite F.finite_toSet).mpr fun z hz ↦ hm z (ha z hz)]
    with i hi hi'
  exact hu (h ⟨hi, hi'⟩)

instance : FrechetUrysohnSpace (X G) where
  closure_subset_seqClosure := by
    classical
    intro D x hx
    obtain ⟨f, hf, hle⟩ := mem_closure_iff_ultrafilter.mp hx
    obtain ⟨t, ht, hb, hl⟩ := exists_seq_strictMono_tendsto x.ht
    let p (y : X G) := if t 0 < y.ht then y.E else ∅
    have hp (y) : Strict G (t 0) (p y) := by
      unfold p
      split
      · exact y.strict ‹_›
      exact strict_empty _ _
    have hT (n : ℕ) : ∀ᶠ y in (f : Filter (X G)), y ∈ D ∧ t n < y.ht :=
      Eventually.and (show ∀ᶠ y in (f : Filter (X G)), y ∈ D from hf)
        (hle ((open_height _).mem_nhds (hb n)))
    obtain ⟨r, A, hr, _, _, hm, hs, he⟩ := G.select f p (fun i ↦ (hp i).1)
      (fun i ↦ (hp i).2) _ hT
    refine ⟨r, fun n ↦ (hr n).1, converges ?_ ?_⟩
    · intro s hs'
      exact ((tendsto_order.mp hl).1 s hs').mono fun n h ↦ h.trans (hr n).2
    intro z hz
    have hz' : z ∉ limSet f p := by
      intro h
      obtain ⟨y, hy, hy'⟩ := ((show ∀ᶠ y in (f : Filter (X G)), z ∈ p y from h).and
        (show ∀ᶠ y in (f : Filter (X G)), z ∉ y.E from hle ((open_miss _).mem_nhds hz))).exists
      unfold p at hy
      split at hy
      · exact hy' hy
      exact hy.elim
    obtain ⟨m, h⟩ := not_forall.mp (mt (he z).mp hz')
    filter_upwards [eventually_ge_atTop m] with n hn he'
    have eq : p (r n) = (r n).E := ite_eq_left ((ht.monotone (Nat.zero_le _)).trans_lt (hr n).2)
    exact h (hm hn (hs n (eq.symm ▸ he')))


/-- A label with empty strict profile at the specified height. -/
def peak (G : Grid R) (t : ℚ) : X G :=
  label (strict_empty G t) (strict_empty G t).wide.bound.choose_spec

/-- A sequence of such labels escaping every bounded height interval. -/
def peaks (G : Grid R) (n : ℕ) := peak G n

theorem all_limits (x : X G) : Tendsto (peaks G) atTop (𝓝 x) := by
  refine converges ?_ ?_
  · intro t _
    exact (tendsto_natCast_atTop_atTop (R := ℚ)).eventually (eventually_gt_atTop t)
  intro z _
  filter_upwards [(tendsto_natCast_atTop_atTop (R := ℚ)).eventually
    (eventually_gt_atTop z.1.1)] with n hn hz
  exact hn.not_ge (X.bounds (peaks G n) |>.2.2.1 z hz)

instance : Nonempty (X G) := ⟨peak G 0⟩

instance : PreirreducibleSpace (X G) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨n, hn, hn'⟩ := (((all_limits x).eventually (hu.eventually_mem hx)).and
      ((all_limits y).eventually (hv.eventually_mem hy))).exists
    exact ⟨peaks G n, trivial, hn, hn'⟩

theorem not_sober (G : Grid R) : ¬SoberSpace (X G) := by
  intro h
  have hi : IsIrreducible (univ : Set (X G)) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi isClosed_univ
  obtain ⟨t, ht⟩ := exists_gt x.ht
  have hle : peak G t ≤ x := spec_iff.mp (specLE_iff_specializes.mpr (hx.specializes trivial))
  exact ht.not_ge (X.hmono hle)

theorem not_baire (G : Grid R) : ¬BaireSpace (X G) := by
  intro h
  have hd (n : ℕ) : Dense {x : X G | (n : ℚ) < x.ht} := by
    obtain ⟨t, ht⟩ := exists_gt (n : ℚ)
    exact (open_height n).dense ⟨peak G t, ht⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen (fun n : ℕ ↦ open_height n) hd).nonempty
  obtain ⟨n, hn⟩ := exists_nat_gt x.ht
  exact hn.not_ge (show (n : ℚ) < x.ht from mem_iInter.mp hx n).le

/-- The target result of the profile construction. -/
def Example : Prop := ∃ (Y : Type) (_ : TopologicalSpace Y),
    DSpace Y ∧ ScottTopologySpace Y ∧ LocallyCompactSpace Y ∧ FrechetUrysohnSpace Y ∧
    SequentialSpace Y ∧ (∃ u : ℕ → Y, ∀ y, Tendsto u atTop (𝓝 y)) ∧
    ¬BaireSpace Y ∧ ¬SoberSpace Y

theorem Grid.example_of_grid (G : Grid R) [LocallyCompactSpace (X G)] : Example :=
  ⟨X G, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ⟨peaks G, all_limits⟩, not_baire G, not_sober G⟩

end TopologyByExample.PacketScott
