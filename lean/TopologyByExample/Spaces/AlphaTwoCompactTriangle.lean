/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactCoding
import all TopologyByExample.Spaces.AlphaTwoGroupTriangle

/-!
# A triangle of null cube data preserving the reserve

Encode the data by a countable family of generators and apply the finite
column corrections from the countable Ramsey group. Decoding their finite
readings gives the corresponding masks on the compact cube.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large e coord)


/-- All ordered pairs above the diagonal in M. -/
def pairs (M : Set ℕ) : Set D := {p | p.1 ∈ M ∧ p.2 ∈ M ∧ p.1 < p.2}

theorem pairs_mono {M N : Set ℕ} (h : M ⊆ N) : pairs M ⊆ pairs N :=
  fun _ hp ↦ ⟨h hp.1, h hp.2.1, hp.2.2⟩

private theorem null_generators (p : D → D) (hp : Injective p) :
    RamseyGroup.RowsNull (fun i j ↦ e (p (i, j))) := by
  intro i t
  have hi : Injective (fun j ↦ p (i, j)) := fun _ _ h ↦ (Prod.mk.inj (hp h)).2
  have hc := ((finite_singleton t).preimage hi.injOn)
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [hc.compl_mem_cofinite] with j hj
  exact (RamseyGroup.coord_e _ _).trans (ite_eq_right (show p (i, j) ≠ t from hj))

/-- Adding a whole triangle of null data preserves the ability to read
the basis units after shrinking the reserve. -/
theorem Free.thin {P : Set K} (hp : Free P) {x : D → K} (hx : Tendsto x cofinite (𝓝 0))
    {S : Set ℕ} (hs : S.Infinite) :
    ∃ M ⊆ S, M.Infinite ∧ Free (P ∪ x '' pairs M) := by
  classical
  obtain ⟨R, hr, l, hl, hk, he⟩ := hp
  obtain ⟨k, p, L, hi, hm, hb, hd⟩ := encode x hx l hl
  obtain ⟨b, hb'⟩ := Ultrafilter.nonempty_of_mem hr
  have : Nonempty (Pos R) := ⟨⟨(b, 0), hb'⟩⟩
  let y (i j) := e (p (i, j))
  let r (t : Pos R) := t.val.1
  obtain ⟨q, a, f, hf, hs', h, I, hI, U, hu, ha⟩ :=
    RamseyGroup.prepare L hm r y (null_generators p hi) hs
  let j (t : Pos (R ∩ U)) : Pos R := ⟨t.val, t.property.1⟩
  have hunit (i s : Pos R) : L i (e (k s.val)) = if s = i then 1 else 0 := by
    simp only [hb, he, read_unit, Subtype.val_inj]
  let M := f '' I
  have hex (t : Pos (R ∩ U)) : ∃ c : Char, Continuous c ∧
      (∀ z ∈ P ∪ x '' pairs M, c z = 0) ∧
      ∀ s : Pos (R ∩ U), c (unit s.val) = read t.val (unit s.val) := by
    obtain ⟨n, hn⟩ := RamseyGroup.eventually_kills hf h I (hm (j t))
    obtain ⟨d, hbuilt, heq, ht⟩ :=
      RamseyGroup.clear_tail h ha n _ (RamseyGroup.Built.read L _) hn
    obtain ⟨c, hc, hv⟩ := decode hbuilt (fun s ↦ k s.val) hunit l hl
    refine ⟨c, hc, ?_, ?_⟩
    · rintro z (hz | ⟨⟨_, _⟩, ⟨⟨i, hi, rfl⟩, ⟨m, hmi, rfl⟩, him⟩, rfl⟩)
      · exact (hv z 0 fun a ↦ by rw [hk a z hz, map_zero]).trans (map_zero _)
      exact (hv _ (y (f i) (f m)) fun a ↦ (hd a _).symm).trans
        (ht m hmi (Nat.zero_le _) i hi (hf.lt_iff_lt.mp him))
    intro s
    refine (hv _ (e (k s.val)) fun i ↦ (hb i _).symm).trans ?_
    refine (heq _ ?_).trans ((hb _ _).trans (he (j t) (j s)))
    intro i hni
    rw [hb, he i (j s), read_unit, ite_eq_right]
    intro he'
    exact hni (show i.val.1 ∈ U from he' ▸ s.property.2)
  choose c hc hcP hcE using hex
  exact ⟨M, image_subset_iff.mpr (fun i _ ↦ hs' i), hI.image hf.injective.injOn,
    R ∩ U, inter_mem hr hu, c, hc, hcP, hcE⟩

end TopologyByExample.Alpha.CompactRamsey
