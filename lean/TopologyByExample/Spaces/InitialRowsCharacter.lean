/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsWindows
public import TopologyByExample.Theorems.PiBases

/-!
# Character and π-character of initial segments

Countable domains give countable neighbourhood bases. An uncountable
domain prevents even a countable local π-base when the full rows are dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] {D : Set (L → Bool)}

/-- A countable domain is enough for a countable base at the prefix. -/
theorem countable_basis (p : Point D) (hc : (Iio p.ht).Countable) :
    (𝓝 p).HasCountableBasis (Below p) (fun F ↦ window D F p.bit) := by
  refine ⟨⟨fun U ↦ ⟨window_mem, ?_⟩⟩, ?_⟩
  · rintro ⟨F, hF, hf⟩
    exact mem_of_superset ((window_open F p.bit).mem_nhds (self_mem hF)) hf
  have := hc.to_subtype
  refine (countable_range (fun F : Finset (Iio p.ht) ↦ F.image Subtype.val)).mono ?_
  intro F hF
  refine ⟨F.subtype (· < p.ht), Finset.ext fun i ↦ ?_⟩
  constructor
  · intro hi
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hi
    exact Finset.mem_subtype.mp hj
  intro hi
  exact Finset.mem_image.mpr ⟨⟨i, hF i hi⟩, Finset.mem_subtype.mpr hi, rfl⟩

theorem first (hc : ∀ i : L, (Iio i).Countable) : FirstCountableTopology (Point D) :=
  ⟨fun p ↦ (countable_basis p (hc p.ht)).isCountablyGenerated⟩

variable [Nonempty L] [NoMaxOrder L]

theorem not_pi_character (hd : Dense D) (hh : ∃ a : L, ¬(Iio a).Countable) :
    ¬ CountablePiCharacter (Point D) := by
  intro h
  obtain ⟨a, ha⟩ := hh
  obtain ⟨x, hx⟩ := hd.nonempty
  let p := truncate a (⟨x, hx⟩ : D)
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := h.out p
  have := hb.to_subtype
  choose u hu using fun V : B ↦ (ho V V.property).2
  choose F hf hs using fun V : B ↦ window_mem ((ho V V.property).1.mem_nhds (hu V))
  obtain ⟨i, hi, hn⟩ := not_subset.mp (fun hs ↦
    ha ((countable_iUnion fun V : B ↦ (F V).countable_toSet).mono hs))
  have ht : Below p {i} := by simpa [Below, p, truncate]
  obtain ⟨U, hU, hsub⟩ := hr _ (window_open _ _) (self_mem ht)
  let V : B := ⟨U, hU⟩
  let v := update (u V).bit i (!(p.bit i))
  obtain ⟨q, hq⟩ := window_nonempty hd (insert i (F V)) v
  have hv : q ∈ window D (F V) (u V).bit := by
    intro j hj
    have hne : j ≠ i := fun he ↦ hn (mem_iUnion.mpr ⟨V, he ▸ hj⟩)
    have h := hq j (Finset.mem_insert_of_mem hj)
    exact ⟨h.1, h.2.trans (update_of_ne hne _ _)⟩
  have he := (hsub (hs V hv) i (Finset.mem_singleton_self _)).2
  have hc := he.symm.trans (hq i (Finset.mem_insert_self _ _)).2
  simp [v] at hc

end TopologyByExample.InitialRows
