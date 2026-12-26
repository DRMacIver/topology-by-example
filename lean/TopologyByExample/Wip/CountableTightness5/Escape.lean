/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTightness.Families
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.TreePoset.Poset
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Wip.CountableTightness5.Hull
import TopologyByExample.Wip.CountableTightness5.Closure

/-!
# Compact spaces without points of countable character

Let `Y` be a compact regular family of subsets of `ω₁` in a transitive model, no point of which is
determined by countably many indices. Then no sequence of length `ω₁` lists all points of `Y`. For
the proof we choose an increasing sequence of countable sets `c a` of indices, such that each `c a`
is contained in a point, contains with each index the index of a smaller neighbourhood, and is not
contained in the point with number `a`. By compactness a point contains all sets `c a`.

This is the argument of Čech and Pospíšil, for one branch of their tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Y c e i j k y z : ZFSet.{u}}

/-- The closure of the basic set `j` of the family `Y` is contained in the basic set `i`. -/
@[expose] def Inner (Y j i : ZFSet.{u}) : Prop :=
  ∀ y ∈ Y, i ∈ y ∨ ∃ k ∈ y, ∀ v ∈ Y, j ∈ v → k ∉ v

theorem definable_inner (hY : Y ∈ V) : Definable2 V (Inner Y) := by
  unfold Inner
  zfdef

/-- Points of a regular family are closed. -/
theorem exists_mem_not_mem (hr : RegularFamilyIn (aleph1In V) Y) (hy : y ∈ Y) (hz : z ∈ Y)
    (h : y ≠ z) : ∃ i ∈ y, i ∉ z := by
  by_contra! hyz
  obtain ⟨i, hi, hiy⟩ : ∃ i ∈ z, i ∉ y := by
    by_contra! hzy
    exact h (ZFSet.ext fun i ↦ ⟨hyz i, hzy i⟩)
  obtain ⟨j, hj, h2⟩ := hr.2.2 z hz i hi
  obtain ⟨k, hk, h3⟩ := (h2 y hy).resolve_left hiy
  exact h3 z hz hj (hyz k hk)

/-- **Compactness.** Let the set `c` contain with each index the index of a smaller neighbourhood.
If each finite part of `c` is contained in a point, then `c` is contained in a point. -/
theorem exists_subset_point (hY : Y ∈ V) (hr : RegularFamilyIn (aleph1In V) Y)
    (hc : CompactFamilyIn V (aleph1In V) ZFSet.omega Y) (hcV : c ∈ V)
    (hci : ∀ i ∈ c, ∃ j ∈ c, Inner Y j i)
    (hf : ∀ d ∈ b3FinSubsetsIn V c, ∃ y ∈ Y, d ⊆ y) : ∃ y ∈ Y, c ⊆ y := by
  have h1 := aleph1In_mem (M := V)
  obtain ⟨z, hz, hzI⟩ := hc (ZFSet.sep (fun k ↦ ∃ j ∈ c, ∀ v ∈ Y, j ∈ v → k ∉ v) (aleph1In V))
    (sep_mem_of_definable (by zfdef) h1) ZFSet.sep_subset fun d _ hd ↦ by
      have hdf := FarRelationRows.FarRel.finite_of_part hd
      classical
      have hch : ∀ k ∈ {k | k ∈ d}, ∃ j ∈ c, ∀ v ∈ Y, j ∈ v → k ∉ v :=
        fun k hk ↦ (ZFSet.mem_sep.mp (hd.1 hk)).2
      choose! F hFc hF using hch
      obtain ⟨p, hp, hpm⟩ := CccPrecaliber.exists_finite_mem hcV (hdf.toFinset.image F)
        fun x hx ↦ by
          obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hx
          exact hFc k (hdf.mem_toFinset.mp hk)
      obtain ⟨y, hy, hpy⟩ := hf p hp
      exact ⟨y, hy, fun k hk ↦ hF k hk y hy
        (hpy ((hpm _).mpr (Finset.mem_image_of_mem _ (hdf.mem_toFinset.mpr hk))))⟩
  refine ⟨z, hz, fun i hi ↦ ?_⟩
  obtain ⟨j, hj, h⟩ := hci i hi
  refine (h z hz).resolve_right fun ⟨k, hk, h2⟩ ↦ hzI k (ZFSet.mem_sep.mpr ⟨?_, j, hj, h2⟩) hk
  exact (hr.1 z hz).1 hk

/-- Each countable subset of a point belongs to a countable subset which contains with each index
the index of a smaller neighbourhood. -/
theorem exists_closed_part (hY : Y ∈ V) (hr : RegularFamilyIn (aleph1In V) Y) (hy : y ∈ Y)
    (hcV : c ∈ V) (hcy : c ⊆ y) (hcc : IsCountableIn V c) : ∃ d ∈ ctbl V (aleph1In V), c ⊆ d ∧
      d ⊆ y ∧ ∀ i ∈ d, ∃ j ∈ d, Inner Y j i := by
  have h1 := aleph1In_mem (M := V)
  have hyV := trans hY hy
  have hy1 := (hr.1 y hy).1
  have hI := definable_inner hY
  obtain ⟨C, hC, hC1, hCu, hCc⟩ := exists_closure_points (V := V)
    (Q := fun a η ↦ ∀ i ∈ a, (∀ x ∈ a, x = i) → i ∈ y → η ∈ y ∧ Inner Y η i) (by zfdef [hI])
      fun a _ ↦ by
        by_cases h : ∃ i ∈ a, (∀ x ∈ a, x = i) ∧ i ∈ y
        · obtain ⟨i, hi, h, hiy⟩ := h
          obtain ⟨j, hj, h2⟩ := hr.2.2 y hy i hiy
          exact ⟨j, hy1 hj, fun i' hi' _ _ ↦ h i' hi' ▸ ⟨hj, h2⟩⟩
        · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero,
            fun i hi h2 hiy ↦ (h ⟨i, hi, h2, hiy⟩).elim⟩
  obtain ⟨β, hβ, hcβ⟩ := exists_bound_of_isCountableIn_aleph1 hcV (fun _ h ↦ hy1 (hcy h)) hcc
  obtain ⟨δ, hδ, hβδ⟩ := hCu β hβ
  have hδ1 := hC1 hδ
  have hδV := trans h1 hδ1
  have hd : ZFSet.sep (· ∈ y) δ ∈ V := sep_mem_of_definable (by zfdef) hδV
  have hδo := isOrdinal_aleph1In.mem hδ1
  refine ⟨_, (mem_ctbl h1).mpr ⟨hd, fun x hx ↦ hy1 (ZFSet.mem_sep.mp hx).2,
    isCountableIn_of_subset hd hδV ZFSet.sep_subset (isCountableIn_of_mem_aleph1In hδ1)⟩,
    fun x hx ↦ ZFSet.mem_sep.mpr ⟨hδo.isTransitive.mem_trans (hcβ x hx) hβδ, hcy hx⟩,
    fun x hx ↦ (ZFSet.mem_sep.mp hx).2, fun i hi ↦ ?_⟩
  obtain ⟨hi, hiy⟩ := ZFSet.mem_sep.mp hi
  obtain ⟨j, hj, h⟩ := hCc δ hδ {i} ((mem_finSubsetsIn_iff h1).mpr
    ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hy1 hiy, (Set.finite_singleton i).subset
      fun x hx ↦ ZFSet.mem_singleton.mp hx⟩) fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hi
  obtain ⟨hjy, h⟩ := h i (ZFSet.mem_singleton.mpr rfl) (fun x hx ↦ ZFSet.mem_singleton.mp hx) hiy
  exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, hjy⟩, h⟩

/-- **Many points.** If no point of a compact regular family is determined by countably many
indices, then no sequence of length `ω₁` lists all points. -/
theorem exists_unlisted (hY : Y ∈ V) (hr : RegularFamilyIn (aleph1In V) Y)
    (hc : CompactFamilyIn V (aleph1In V) ZFSet.omega Y) (hn : ¬ PointedFamilyIn V ZFSet.omega Y)
    (he : e ∈ V) (hef : ZFSet.IsFunc (aleph1In V) Y e) :
    ∃ y ∈ Y, ∀ a ∈ aleph1In V, y ≠ apply e a := by
  have h1 := aleph1In_mem (M := V)
  have hO := isOrdinal_aleph1In (M := V)
  have hB := ctbl_mem (V := V) h1
  have h0 : ∅ ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  have hI := definable_inner hY
  let St (α r c : ZFSet.{u}) : Prop := (∀ b ∈ α, ∀ c' ∈ ctbl V (aleph1In V),
    ZFSet.pair b c' ∈ r → c' ⊆ c) ∧ (∀ i ∈ c, ∃ j ∈ c, Inner Y j i) ∧ (∃ y ∈ Y, c ⊆ y) ∧
      ∃ i ∈ c, ∀ w ∈ Y, ZFSet.pair α w ∈ e → i ∉ w
  have hSt : Definable3 V St := by unfold St; zfdef [hI]
  -- the union of an increasing sequence of sets which are contained in points
  have key {α r : ZFSet.{u}} (hα : α ∈ V) (hα1 : α ⊆ aleph1In V) (hr' : r ∈ V)
      (hrf : ZFSet.IsFunc α (ctbl V (aleph1In V)) r)
      (hp : ∀ b ∈ α, St b (restrict r b) (apply r b)) : ∃ c ∈ V, (∀ b ∈ α, apply r b ⊆ c) ∧
        (∃ y ∈ Y, c ⊆ y) ∧ c = ZFSet.sep (fun i ↦ ∃ b ∈ α, ∃ c' ∈ ctbl V (aleph1In V),
          ZFSet.pair b c' ∈ r ∧ i ∈ c') (aleph1In V) := by
    have hcm {i} : i ∈ ZFSet.sep (fun i ↦ ∃ b ∈ α, ∃ c' ∈ ctbl V (aleph1In V),
        ZFSet.pair b c' ∈ r ∧ i ∈ c') (aleph1In V) ↔ ∃ b ∈ α, i ∈ apply r b := by
      refine ZFSet.mem_sep.trans ⟨fun ⟨_, b, hb, c', _, h, hi⟩ ↦
        ⟨b, hb, ((pair_mem_func hrf).mp h).2 ▸ hi⟩, fun ⟨b, hb, hi⟩ ↦ ?_⟩
      have h := apply_mem_codomain hrf hb
      exact ⟨((mem_ctbl h1).mp h).2.1 hi, b, hb, _, h, mem_of_func hrf hb, hi⟩
    refine ⟨_, sep_mem_of_definable (by zfdef) h1, fun b hb i hi ↦ hcm.mpr ⟨b, hb, hi⟩, ?_, rfl⟩
    refine exists_subset_point hY hr hc (sep_mem_of_definable (by zfdef) h1) (fun i hi ↦ ?_)
      fun d hd ↦ ?_
    · obtain ⟨b, hb, hi⟩ := hcm.mp hi
      obtain ⟨j, hj, h⟩ := (hp b hb).2.1 i hi
      exact ⟨j, hcm.mpr ⟨b, hb, hj⟩, h⟩
    · obtain ⟨hdc, hdf⟩ := (mem_finSubsetsIn_iff (sep_mem_of_definable (by zfdef) h1)).mp hd
      have hd' : (∀ x, x ∉ d) ∨ ∃ b ∈ α, d ⊆ apply r b := by
        refine hdf.induction_on_subset (motive := fun s _ ↦ (∀ x, x ∉ s) ∨
          ∃ b ∈ α, ∀ x ∈ s, x ∈ apply r b) _ (.inl fun _ h ↦ h) fun {i s} hi _ _ ih ↦ .inr ?_
        obtain ⟨b, hb, hib⟩ := hcm.mp (hdc hi)
        rcases ih with h | ⟨b', hb', h⟩
        · exact ⟨b, hb, fun x hx ↦ (Set.mem_insert_iff.mp hx).elim (· ▸ hib) fun h' ↦ (h x h').elim⟩
        have hm {b b'} (hb : b ∈ α) (hb' : b' ∈ α) (h : b ∈ b') : apply r b ⊆ apply r b' :=
          (hp b' hb').1 b h _ (apply_mem_codomain hrf hb)
            (pair_mem_restrict.mpr ⟨mem_of_func hrf hb, h⟩)
        rcases (hO.mem (hα1 hb)).mem_trichotomous (hO.mem (hα1 hb')) with h' | rfl | h'
        · exact ⟨b', hb', fun x hx ↦ (Set.mem_insert_iff.mp hx).elim
            (· ▸ hm hb hb' h' hib) (h x)⟩
        · exact ⟨b, hb, fun x hx ↦ (Set.mem_insert_iff.mp hx).elim (· ▸ hib) (h x)⟩
        · exact ⟨b, hb, fun x hx ↦ (Set.mem_insert_iff.mp hx).elim (· ▸ hib)
            fun hx ↦ hm hb' hb h' (h x hx)⟩
      rcases hd' with h | ⟨b, hb, h⟩
      · exact ⟨_, apply_mem_codomain hef h0, fun x hx ↦ (h x hx).elim⟩
      · obtain ⟨y, hy, h2⟩ := (hp b hb).2.2.1
        exact ⟨y, hy, fun x hx ↦ h2 (h hx)⟩
  have hemp : (∅ : ZFSet.{u}) ∈ ctbl V (aleph1In V) := (mem_ctbl h1).mpr
    ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_of_subset (empty_mem V) omega_mem
      (ZFSet.empty_subset _) isCountableIn_omega⟩
  obtain ⟨F, hF, hFs⟩ := exists_ord_seq_of_step h1 hO hB hemp hSt fun α hα r hr' hrf hp ↦ by
    have hαV := trans h1 hα
    obtain ⟨c, hcV, hbc, ⟨y, hy, hcy⟩, hce⟩ :=
      key hαV (hO.isTransitive _ hα) hr' hrf hp
    have hcc : IsCountableIn V c := by
      rw [hce]
      refine CccPrecaliber.isCountableIn_biUnion (R := fun b i ↦ ∃ c' ∈ ctbl V (aleph1In V),
        ZFSet.pair b c' ∈ r ∧ i ∈ c') hαV h1 (isCountableIn_of_mem_aleph1In hα) (by zfdef)
          fun b hb ↦ ?_
      have hbV := trans hαV hb
      have hv := (mem_ctbl h1).mp (apply_mem_codomain hrf hb)
      refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) h1) hv.1 (fun i hi ↦ ?_)
        hv.2.2
      obtain ⟨-, c', -, h, hi⟩ := ZFSet.mem_sep.mp hi
      exact ((pair_mem_func hrf).mp h).2 ▸ hi
    have heα := apply_mem_codomain hef hα
    obtain ⟨z, hz, hcz, hze⟩ : ∃ z ∈ Y, c ⊆ z ∧ z ≠ apply e α := by
      by_cases h : y = apply e α
      · by_contra! h'
        exact hn ⟨y, hy, c, hcV, hcy, hcc, fun v hv hcv ↦ (h' v hv hcv).trans h.symm⟩
      · exact ⟨y, hy, hcy, h⟩
    obtain ⟨i, hi, hie⟩ := exists_mem_not_mem hr hz heα hze
    have hiV := trans (trans hY hz) hi
    obtain ⟨d, hd, hcd, hdz, hdi⟩ := exists_closed_part hY hr hz (insert_mem hiV hcV)
      (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hi) (hcz ·))
        (isCountableIn_insert hiV hcV hcc)
    refine ⟨d, hd, fun b hb c' _ h x hx ↦ hcd (ZFSet.mem_insert_of_mem _ (hbc b hb
      (((pair_mem_func hrf).mp h).2 ▸ hx))), hdi, ⟨z, hz, hdz⟩, i, hcd (ZFSet.mem_insert _ _),
        fun w _ hw ↦ ((pair_mem_func hef).mp hw).2 ▸ hie⟩
  obtain ⟨hFV, hFf⟩ := (mem_funsIn h1 hB).mp hF
  obtain ⟨c, -, hbc, ⟨y, hy, hcy⟩, -⟩ := key h1 (fun _ h ↦ h) hFV hFf hFs
  refine ⟨y, hy, fun a ha h ↦ ?_⟩
  obtain ⟨i, hi, h2⟩ := (hFs a ha).2.2.2
  exact h2 _ (apply_mem_codomain hef ha) (mem_of_func hef ha) (h ▸ hcy (hbc a ha hi))

end TopologyByExample.Forcing.SpacePromise
