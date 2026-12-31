/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Local
import TopologyByExample.Theorems.PseudoradialDichotomy
import all TopologyByExample.Theorems.CoverGames

/-!
# Compact witnesses to adherence under PFA

In a k-Lindelöf space where compact-finite sets are locally finite,
countable fan tightness suffices to detect adherence at each point on
a single compact set. If no such compact set exists, the finite fan
selections supply both sides of the ultrafilter obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

open Set Filter Order
open SetTheory

open CoverGames Topology TopologicalSpace

universe u

variable {X : Type u} [TopologicalSpace X]

/-- If compact-finite sets are locally finite, countable fan tightness gives
the compact-set side of the ultrafilter obstruction at each limit. -/
theorem compact_hits (hf : FanTightness .fin X) (hl : compactFinite.LocalFiniteness X)
    {p : X} {q : Ultrafilter X} (hq : (q : Filter X) ≤ 𝓝 p)
    {B : Set X} (hB : B ∈ q) (he : B ⊆ (saturation {p})ᶜ)
    (F : Set (Set X)) (hc : F.Countable) (hs : F ⊆ {A | A ∈ q}) :
    ∃ K : Set X, IsCompact K ∧ ∀ A ∈ F, (K ∩ (A ∩ B)).Nonempty := by
  by_contra! H
  obtain ⟨S, hm, hb, hanti, hdis⟩ := trace_of_family q B hB F hc hs
    (by simpa only [not_nonempty_iff_eq_empty] using H)
  have hcl (n) : p ∈ closure (S n) := mem_closure_iff_nhds.mpr fun U hu ↦
    Filter.nonempty_of_mem (inter_mem (hq hu) (hm n) : U ∩ S n ∈ (q : Filter X))
  obtain ⟨T, ht, hfin, hp⟩ := hf.out p S hcl
  exact avoids hl (finite_inter hanti hdis T ht hfin)
    (iUnion_subset fun n ↦ (ht n).trans ((hb n).trans he)) hp

/-- The k′ property under PFA. The compact witness detects the given
point, even if the original subset fails to be closed at other points. -/
theorem compact_witness (hp : PFAFor.{u}) (h : CountableSubcover .compact X)
    (hf : FanTightness .fin X) (hl : compactFinite.LocalFiniteness X)
    {A : Set X} {p : X} (had : p ∈ closure A) :
    ∃ K : Set X, IsCompact K ∧ p ∈ closure (A ∩ K) := by
  have := hf.countablyTight
  obtain ⟨B, hb, hc, hB⟩ := CountablyTightSpace.out _ _ had
  obtain ⟨q, hq, ht⟩ := mem_closure_iff_ultrafilter.mp hB
  by_contra! hn
  have he : B ⊆ (saturation {p})ᶜ := by
    intro x hx he
    obtain ⟨y, hy, hd⟩ := mem_saturation_iff.mp he
    obtain rfl : y = p := hy
    exact hn {x} isCompact_singleton
      (closure_mono (show {x} ⊆ A ∩ {x} from singleton_subset_iff.mpr ⟨hb hx, rfl⟩) hd)
  refine impossible hp h q (fun _ ↦ B) (compact_hits hf hl ht hq he)
    (tests_of_selections h q (fun _ ↦ B) ?_) (fun _ ↦ hc)
  intro E hE
  have hcl (n) : p ∈ closure (E n ∩ B) := mem_closure_iff_nhds.mpr fun U hu ↦
    Filter.nonempty_of_mem
      (inter_mem (ht hu) (inter_mem (hE n) hq) : U ∩ (E n ∩ B) ∈ (q : Filter X))
  obtain ⟨T, hT, hf', ha⟩ := hf.out p (fun n ↦ E n ∩ B) hcl
  refine ⟨T, hf', hT, ?_⟩
  rintro ⟨K, hk, hsub⟩
  exact hn K hk (closure_mono (subset_inter
    (iUnion_subset fun n ↦ (hT n).trans (inter_subset_right.trans hb)) hsub) ha)

/-- Countable fan tightness in a pseudoradial k-Lindelöf space implies
compact coherence under PFA. -/
theorem coherent [RadialMore.Pseudo X] (hp : PFAFor.{u})
    (h : CountableSubcover .compact X) (hf : FanTightness .fin X) :
    CompactlyCoherentSpace X := by
  have := hf.countablyTight
  refine CompactlyCoherentSpace.of_isClosed fun A ha ↦ isClosed_of_closure_subset fun p had ↦ ?_
  obtain ⟨K, hk, hK⟩ := compact_witness hp h hf compactFinite.of_tight_pseudoradial had
  obtain ⟨C, hc, he⟩ := isClosed_induced_iff.mp (ha _ (hk.insert p))
  have agree (z : X) (hz : z ∈ insert p K) : z ∈ C ↔ z ∈ A :=
    Set.ext_iff.mp he ⟨z, hz⟩
  exact (agree p (mem_insert _ _)).mp (closure_minimal (s := A ∩ K)
    (fun x hx ↦ (agree x (mem_insert_of_mem _ hx.2)).mpr hx.1) hc hK)

end TopologyByExample.Bisequential
