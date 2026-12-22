/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterExtension
public import TopologyByExample.Theorems.ClosedRetracts
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Order.Filter.Curry

/-!
# The Arens–Fort triangle

Take three copies of `ℕ × ℕ`, cyclically ordered, and three points. The columns of a copy converge
to its own point and the sets with finite columns converge to the next point. A further point has
the Arens–Fort neighbourhoods in all three copies. The space is countable, compact, coherent and
semiregular. Any two of the three points share limits in one copy, but no ultrafilter converges to
all three of them. It follows that every retract is closed, although there is a compact set which is
not closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ArensFortTriangle

/-- Three copies of the grid. -/
abbrev Grid := ZMod 3 × ℕ × ℕ

/-- The traces of the neighbourhoods of the limit points on the isolated points. The index `none`
is the Arens–Fort point. -/
def traces : Option (ZMod 3) → Filter Grid
  | some i => (⨆ n, map (fun m ↦ (i, n, m)) atTop) ⊔ map (Prod.mk (i - 1)) (comap Prod.fst atTop)
  | none => ⨆ i, map (Prod.mk i) (atTop.curry atTop)

/-- The space of three grids and four limit points. -/
abbrev Space := FilterExtension traces

open FilterExtension

theorem mem_some {i : ZMod 3} {G : Set Grid} : G ∈ traces (some i) ↔
    (∀ n, ∀ᶠ m in atTop, (i, n, m) ∈ G) ∧ ∀ᶠ n in atTop, ∀ m, (i - 1, n, m) ∈ G := by
  have h : G ∈ map (Prod.mk (i - 1)) (comap Prod.fst (atTop : Filter ℕ)) ↔
      ∀ᶠ n in atTop, ∀ m : ℕ, (i - 1, n, m) ∈ G := by
    rw [mem_map, ← eventually_mem_set, eventually_comap]
    exact eventually_congr (.of_forall fun n ↦
      ⟨fun h m ↦ h (n, m) rfl, by rintro h ⟨_, m⟩ rfl; exact h m⟩)
  rw [traces, mem_sup, h, mem_iSup]
  rfl

theorem mem_none {G : Set Grid} : G ∈ traces none ↔
    ∀ i, ∀ᶠ n in atTop, ∀ᶠ m in atTop, (i, n, m) ∈ G := by
  rw [traces, mem_iSup]
  rfl

theorem traces_le (j : Option (ZMod 3)) : traces j ≤ cofinite := by
  intro G hG
  have hF : Gᶜ.Finite := hG
  have hcol (i n) : ∀ᶠ m in atTop, (i, n, m) ∈ G := by
    rw [← Nat.cofinite_eq_atTop]
    have : Function.Injective fun m : ℕ ↦ ((i, n, m) : Grid) := fun _ _ h ↦ by simpa using h
    exact this.tendsto_cofinite hG
  cases j with
  | none => exact mem_none.mpr fun i ↦ .of_forall (hcol i)
  | some i =>
    refine mem_some.mpr ⟨hcol i, ?_⟩
    have h := (hF.image fun d ↦ d.2.1).compl_mem_cofinite
    rw [Nat.cofinite_eq_atTop] at h
    filter_upwards [h] with n hn m
    by_contra hm
    exact hn ⟨_, hm, rfl⟩

instance (j : Option (ZMod 3)) : (traces j).NeBot := by
  refine ⟨fun h ↦ ?_⟩
  have h : ∅ ∈ traces j := h ▸ mem_bot
  cases j with
  | none =>
    obtain ⟨n, hn⟩ := (mem_none.mp h 0).exists
    exact hn.exists.choose_spec
  | some i => exact ((mem_some.mp h).1 0).exists.choose_spec

instance t1Space : T1Space Space := FilterExtension.t1Space traces_le

private theorem cyclic (i : ZMod 3) : i - 1 ≠ i ∧ i + 1 ≠ i ∧ i + 1 ≠ i - 1 := by
  decide +revert

theorem semiregularSpace : SemiregularSpace Space := by
  refine FilterExtension.semiregularSpace traces_le (fun _ ↦ inferInstance) fun j G hG ↦ ?_
  cases j with
  | none =>
    refine ⟨G ∩ {d | d.2.1 ≠ 0}, inter_mem hG (mem_none.mpr fun i ↦ ?_), inter_subset_left, ?_⟩
    · filter_upwards [eventually_ne_atTop 0] with n hn
      exact .of_forall fun _ ↦ hn
    · rintro (_ | i) hi h
      · exact hi rfl
      · obtain ⟨m, hm⟩ := ((mem_some.mp h).1 0).exists
        exact hm.2 rfl
  | some i =>
    obtain ⟨-, h₂, h₃⟩ := cyclic i
    refine ⟨G ∩ {d | d.1 = i - 1 ∨ d.1 = i ∧ d.2.2 ≠ 0}, inter_mem hG (mem_some.mpr
      ⟨fun n ↦ ?_, .of_forall fun n m ↦ .inl rfl⟩), inter_subset_left, ?_⟩
    · filter_upwards [eventually_ne_atTop 0] with m hm
      exact .inr ⟨rfl, hm⟩
    · rintro (_ | k) hk h
      · obtain ⟨n, hn⟩ := (mem_none.mp h (i + 1)).exists
        obtain ⟨m, hm⟩ := hn.exists
        exact hm.2.elim h₃ fun h ↦ h₂ h.1
      · obtain ⟨n, hn⟩ := (mem_some.mp h).2.exists
        have h' : k ≠ i := fun e ↦ hk (e ▸ rfl)
        rcases (hn 0).2 with h | h
        · exact h' (sub_left_injective h)
        · exact h.2 rfl

/-- An infinite part of a column converges to the point of its copy. -/
theorem limit_column {i : ZMod 3} {n : ℕ} {S : Set ℕ} :
    (∀ G ∈ traces (some i), ((fun m ↦ (i, n, m)) '' S \ G).Finite) ∧
      ∀ j, j ≠ some i → ((fun m ↦ (i, n, m)) '' S)ᶜ ∈ traces j := by
  refine ⟨fun G hG ↦ ?_, ?_⟩
  · have h := (mem_some.mp hG).1 n
    rw [← Nat.cofinite_eq_atTop] at h
    refine (Set.Finite.image (fun m ↦ (i, n, m)) h).subset ?_
    rintro _ ⟨⟨m, _, rfl⟩, hm⟩
    exact ⟨m, hm, rfl⟩
  · have h (k : ZMod 3) : ∀ᶠ n' in atTop, ∀ m, (k, n', m) ∈ ((fun m ↦ (i, n, m)) '' S)ᶜ := by
      filter_upwards [eventually_ne_atTop n] with n' hn' m
      rintro ⟨_, _, h⟩
      exact hn' (by simpa using (congrArg (fun d : Grid ↦ d.2.1) h).symm)
    rintro (_ | k) hk
    · exact mem_none.mpr fun k ↦ (h k).mono fun _ h ↦ .of_forall h
    · refine mem_some.mpr ⟨fun n' ↦ .of_forall fun m ↦ ?_, h _⟩
      rintro ⟨_, _, h⟩
      exact hk (congrArg some (congrArg Prod.fst h).symm)

/-- A set with finite columns converges to the point of the next copy. -/
theorem limit_selector {i : ZMod 3} {S : Set (ℕ × ℕ)}
    (hS : ∀ n, {m | (n, m) ∈ S}.Finite) :
    (∀ G ∈ traces (some (i + 1)), (Prod.mk i '' S \ G).Finite) ∧
      ∀ j, j ≠ some (i + 1) → (Prod.mk i '' S)ᶜ ∈ traces j := by
  have h (k : ZMod 3) (n : ℕ) : ∀ᶠ m in atTop, (k, n, m) ∈ (Prod.mk i '' S)ᶜ := by
    have := (hS n).compl_mem_cofinite
    rw [Nat.cofinite_eq_atTop] at this
    filter_upwards [this] with m hm
    rintro ⟨_, hd, h⟩
    obtain ⟨-, rfl⟩ := Prod.mk.inj h
    exact hm hd
  refine ⟨fun G hG ↦ ?_, ?_⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (mem_some.mp hG).2
    rw [add_sub_cancel_right] at hN
    refine (((finite_Iio N).biUnion fun n _ ↦ (hS n).image fun m ↦ (i, n, m))).subset ?_
    rintro _ ⟨⟨⟨n, m⟩, hd, rfl⟩, hn⟩
    refine mem_iUnion₂.mpr ⟨n, ?_, m, hd, rfl⟩
    by_contra hnN
    exact hn (hN n (not_lt.mp hnN) m)
  · rintro (_ | k) hk
    · exact mem_none.mpr fun k ↦ .of_forall (h k)
    · refine mem_some.mpr ⟨h k, .of_forall fun n m ↦ ?_⟩
      rintro ⟨_, _, h⟩
      exact hk (congrArg some (eq_add_of_sub_eq (congrArg Prod.fst h).symm))

theorem exists_limit (E : Set Grid) (hE : E.Infinite) : ∃ S ⊆ E, S.Infinite ∧
    ∃ i : ZMod 3, (∀ G ∈ traces (some i), (S \ G).Finite) ∧
      ∀ j, j ≠ some i → Sᶜ ∈ traces j := by
  by_cases h : ∃ i n, {m | (i, n, m) ∈ E}.Infinite
  · obtain ⟨i, n, h⟩ := h
    refine ⟨_, image_subset_iff.mpr fun m hm ↦ hm, h.image ?_, i, limit_column (n := n)⟩
    exact fun _ _ _ _ h ↦ by simpa using h
  · push Not at h
    obtain ⟨i, hi⟩ : ∃ i, (Prod.mk i ⁻¹' E).Infinite := by
      by_contra! h'
      refine hE ((finite_iUnion fun i ↦ (h' i).image (Prod.mk i)).subset fun d hd ↦ ?_)
      exact mem_iUnion.mpr ⟨d.1, d.2, hd, rfl⟩
    exact ⟨_, image_preimage_subset _ _, hi.image (Prod.mk_right_injective i).injOn, i + 1,
      limit_selector fun n ↦ h i n⟩

theorem isolatedLayer : IsolatedLayer (range (base : Grid → Space)) :=
  FilterExtension.isolatedLayer fun E hE ↦ by
    obtain ⟨S, hS, hi, i, h⟩ := exists_limit E hE
    exact ⟨S, hS, hi, some i, h⟩

instance compactSpace : CompactSpace Space := isolatedLayer.compactSpace

theorem coherentSpace : CoherentSpace Space := isolatedLayer.coherentSpace

/-- The Arens–Fort point is not a limit of a convergent sequence of isolated points. -/
theorem no_limit (E : Set Grid) (_ : E ⊆ univ) (hE : E.Infinite) :
    ∃ G ∈ traces none, (E \ G).Infinite := by
  obtain ⟨S, hS, hi, i, _, h⟩ := exists_limit E hE
  exact ⟨_, h none nofun, hi.mono fun d hd ↦ ⟨hS hd, not_not_intro hd⟩⟩

theorem compl_univ_notMem : (univ : Set Grid)ᶜ ∉ traces none := by
  rw [compl_univ]
  exact empty_notMem _

theorem not_locallyCompactSpace : ¬LocallyCompactSpace Space :=
  FilterExtension.not_locallyCompactSpace (traces_le none) compl_univ_notMem no_limit

theorem not_compactlyGeneratedSpace : ¬CompactlyGeneratedSpace Space :=
  FilterExtension.not_compactlyGeneratedSpace compl_univ_notMem no_limit

theorem not_kcSpace : ¬KCSpace Space :=
  FilterExtension.not_kcSpace compl_univ_notMem no_limit isolatedLayer

section Retract

variable {f : Space → Space} (hf : Continuous f)
include hf

/-- A continuous map cannot fix the point of a copy and send the Arens–Fort point to the point of
the preceding copy. -/
theorem ne_of_columns {i : ZMod 3} (h : f (pt (some (i + 1))) = pt (some (i + 1))) :
    f (pt none) ≠ pt (some i) := by
  intro hp
  have h₁ : i + 1 - 1 = i := add_sub_cancel_right i 1
  obtain ⟨h₂, h₃, h₄⟩ := cyclic i
  let U (k : ℕ) : Set Space := insert (pt (some (i + 1)))
    (base '' {d | d.1 = i + 1 ∨ d.1 = i ∧ k ≤ d.2.1})
  have hU (k n) : ∀ᶠ m in atTop, f (base (i + 1, n, m)) ∈ U k := by
    have ho : IsOpen (U k) := isOpen_insert <| mem_some.mpr
      ⟨fun n ↦ .of_forall fun m ↦ .inl rfl, by
        filter_upwards [eventually_ge_atTop k] with n hn m
        exact .inr ⟨h₁, hn⟩⟩
    exact (mem_some.mp (isOpen_iff.mp (ho.preimage hf) (some (i + 1))
      (by rw [mem_preimage, h]; exact mem_insert _ _))).1 n
  let V : Set Space := insert (pt (some i)) (base '' {d | d.1 = i - 1 ∨ d.1 = i ∧
    ∀ n ≤ d.2.1, ∀ m, f (base (i + 1, n, m)) ≠ base d})
  have hV : IsOpen V := by
    refine isOpen_insert (mem_some.mpr ⟨fun a ↦ ?_, .of_forall fun n m ↦ .inl rfl⟩)
    have key (n : ℕ) : ∀ᶠ c in atTop, ∀ m, f (base (i + 1, n, m)) ≠ base (i, a, c) := by
      have hfin := hU (a + 1) n
      rw [← Nat.cofinite_eq_atTop] at hfin ⊢
      have hinj : Function.Injective fun c : ℕ ↦ (base (i, a, c) : Space) :=
        fun _ _ h ↦ by simpa using base_injective h
      refine ((Set.Finite.image (fun m ↦ f (base (i + 1, n, m))) hfin).preimage
        hinj.injOn).subset fun c hc ↦ ?_
      obtain ⟨m, hm⟩ : ∃ m, f (base (i + 1, n, m)) = base (i, a, c) := by
        simpa using hc
      refine ⟨m, fun hmU ↦ ?_, hm⟩
      change f _ ∈ U _ at hmU
      rw [hm] at hmU
      rcases hmU with h | ⟨d, hd, h⟩
      · exact base_ne_pt _ _ h
      · obtain rfl := base_injective h
        rcases hd with hd | hd
        · exact h₃ hd.symm
        · exact absurd hd.2 (by simp)
    filter_upwards [(eventually_all_finite (finite_Iic a)).mpr fun n _ ↦ key n] with c hc
    exact .inr ⟨rfl, hc⟩
  obtain ⟨n, hn⟩ := (mem_none.mp (isOpen_iff.mp (hV.preimage hf) none
    (by rw [mem_preimage, hp]; exact mem_insert _ _)) (i + 1)).exists
  obtain ⟨m, hmV, hmU⟩ := (hn.and (hU n n)).exists
  rcases hmV with hmV | ⟨d, hd, hmV⟩
  · rcases hmU with hmU | ⟨e, _, hmU⟩
    · exact h₃ (Option.some_injective _ (pt_injective (hmU.symm.trans hmV)))
    · exact base_ne_pt _ _ (hmU.trans hmV)
  · rcases hmU with hmU | ⟨e, he, hmU⟩
    · exact base_ne_pt _ _ (hmV.trans hmU)
    · obtain rfl := base_injective (hmU.trans hmV.symm)
      rcases hd with hd | hd <;> rcases he with he | he
      · exact h₄ (he.symm.trans hd)
      · exact h₂ (hd.symm.trans he.1)
      · exact h₃ (he.symm.trans hd.1)
      · exact hd.2 n he.2 m hmV.symm

/-- A continuous map cannot fix the point of a copy and send the Arens–Fort point to the point of
the next copy. -/
theorem ne_of_selectors {i : ZMod 3} (h : f (pt (some i)) = pt (some i)) :
    f (pt none) ≠ pt (some (i + 1)) := by
  intro hp
  have h₁ : i + 1 - 1 = i := add_sub_cancel_right i 1
  obtain ⟨h₂, h₃, h₄⟩ := cyclic i
  let V (k : ℕ) : Set Space := insert (pt (some (i + 1)))
    (base '' {d | d.1 = i + 1 ∨ d.1 = i ∧ k ≤ d.2.1})
  have hV (k) : ∀ᶠ n in atTop, ∀ᶠ m in atTop, f (base (i - 1, n, m)) ∈ V k := by
    have ho : IsOpen (V k) := isOpen_insert <| mem_some.mpr
      ⟨fun n ↦ .of_forall fun m ↦ .inl rfl, by
        filter_upwards [eventually_ge_atTop k] with n hn m
        exact .inr ⟨h₁, hn⟩⟩
    exact mem_none.mp (isOpen_iff.mp (ho.preimage hf) none
      (by rw [mem_preimage, hp]; exact mem_insert _ _)) (i - 1)
  obtain ⟨s, hs⟩ : ∃ s : ℕ → ℕ, ∀ k, ∀ᶠ n in atTop, f (base (i - 1, n, s n)) ∈ V k := by
    choose N hN using fun k ↦ eventually_atTop.mp (hV k)
    have hex (n) : ∃ m, ∀ k ∈ {k | k ≤ n ∧ N k ≤ n}, f (base (i - 1, n, m)) ∈ V k :=
      ((eventually_all_finite ((finite_Iic n).subset (sep_subset _ _))).mpr
        fun k (hk : k ≤ n ∧ N k ≤ n) ↦ hN k n hk.2).exists
    choose s hs using hex
    exact ⟨s, fun k ↦ by
      filter_upwards [eventually_ge_atTop k, eventually_ge_atTop (N k)] with n hk hn
      exact hs n k ⟨hk, hn⟩⟩
  let U : Set Space := insert (pt (some i)) (base '' {d | d.1 = i - 1 ∨ d.1 = i ∧
    ∀ n, f (base (i - 1, n, s n)) ≠ base d})
  have hU : IsOpen U := by
    refine isOpen_insert (mem_some.mpr ⟨fun a ↦ ?_, .of_forall fun n m ↦ .inl rfl⟩)
    have hfin := hs (a + 1)
    rw [← Nat.cofinite_eq_atTop] at hfin ⊢
    have hinj : Function.Injective fun c : ℕ ↦ (base (i, a, c) : Space) :=
      fun _ _ h ↦ by simpa using base_injective h
    refine ((Set.Finite.image (fun n ↦ f (base (i - 1, n, s n))) hfin).preimage
      hinj.injOn).subset fun c hc ↦ ?_
    obtain ⟨n, hn⟩ : ∃ n, f (base (i - 1, n, s n)) = base (i, a, c) := by
      by_contra! hc'
      exact hc (.inr ⟨rfl, hc'⟩)
    refine ⟨n, fun hnV ↦ ?_, hn⟩
    change f _ ∈ V _ at hnV
    rw [hn] at hnV
    rcases hnV with h | ⟨d, hd, h⟩
    · exact base_ne_pt _ _ h
    · obtain rfl := base_injective h
      rcases hd with hd | hd
      · exact h₃ hd.symm
      · exact absurd hd.2 (by simp)
  have hn := (mem_some.mp (isOpen_iff.mp (hU.preimage hf) (some i)
    (by rw [mem_preimage, h]; exact mem_insert _ _))).2
  obtain ⟨n, hnU, hnV⟩ := (hn.and (hs 0)).exists
  specialize hnU (s n)
  change f _ ∈ U at hnU
  rcases hnU with hnU | ⟨d, hd, hnU⟩
  · rcases hnV with hnV | ⟨e, _, hnV⟩
    · exact h₃ (Option.some_injective _ (pt_injective (hnV.symm.trans hnU)))
    · exact base_ne_pt _ _ (hnV.trans hnU)
  · rcases hnV with hnV | ⟨e, he, hnV⟩
    · exact base_ne_pt _ _ (hnU.trans hnV)
    · obtain rfl := base_injective (hnV.trans hnU.symm)
      rcases hd with hd | hd
      · rcases he with he | he
        · exact h₄ (he.symm.trans hd)
        · exact h₂ (hd.symm.trans he.1)
      · exact hd.2 n hnU.symm

end Retract

/-- Every retract is closed. -/
theorem closedRetracts : ClosedRetracts Space := by
  refine ⟨fun A f hf hA he ↦ ?_⟩
  have hfix {S : Set Grid} {i : ZMod 3} (hS : S.Infinite) (hSA : base '' S ⊆ A)
      (h : (∀ G ∈ traces (some i), (S \ G).Finite) ∧ ∀ j, j ≠ some i → Sᶜ ∈ traces j) :
      f (pt (some i)) = pt (some i) := by
    refine (closedLimit h.1 h.2).map_eq (hS.image base_injective.injOn) ?_ hf (he.mono hSA)
    rintro _ ⟨d, _, rfl⟩
    exact isOpen_base d
  have hcol {i : ZMod 3} {n : ℕ} (h : ∃ᶠ m in atTop, base (i, n, m) ∈ A) :
      f (pt (some i)) = pt (some i) := by
    refine hfix ((Nat.frequently_atTop_iff_infinite.mp h).image fun _ _ _ _ h ↦ by simpa using h)
      ?_ (limit_column (n := n))
    rintro _ ⟨_, ⟨m, hm, rfl⟩, rfl⟩
    exact hm
  have hsel {i : ZMod 3} (h : ∃ᶠ n in atTop, ∃ m, base (i, n, m) ∈ A) :
      f (pt (some (i + 1))) = pt (some (i + 1)) := by
    choose! g hg using fun (n : ℕ) (h : ∃ m, base (i, n, m) ∈ A) ↦ h
    have hi := (Nat.frequently_atTop_iff_infinite.mp h).image
      (f := fun n ↦ (n, g n)) fun _ _ _ _ h ↦ (Prod.mk.inj h).1
    refine hfix (hi.image (Prod.mk_right_injective i).injOn) ?_ (limit_selector fun n ↦ ?_)
    · rintro _ ⟨_, ⟨_, ⟨n, hn, rfl⟩, rfl⟩, rfl⟩
      exact hg n hn
    · refine (finite_singleton (g n)).subset ?_
      rintro m ⟨n', _, h⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
      rfl
  refine isClosed_iff.mpr fun j hj ↦ ?_
  cases j with
  | some i =>
    refine mem_some.mpr ⟨fun n ↦ ?_, ?_⟩
    · by_contra h
      exact hj (hcol (not_eventually.mp h |>.mono fun _ ↦ not_not.mp) ▸ hA _)
    · by_contra h
      have := hsel (i := i - 1) (not_eventually.mp h |>.mono fun n hn ↦ by simpa using hn)
      rw [sub_add_cancel] at this
      exact hj (this ▸ hA _)
  | none =>
    by_contra h
    rw [mem_none] at h
    push Not at h
    obtain ⟨i, h⟩ := h
    have h : ∃ᶠ n in atTop, ∃ᶠ m in atTop, base (i, n, m) ∈ A := by
      simpa [Filter.Frequently] using h
    have h₁ := hcol h.exists.choose_spec
    have h₂ := hsel (h.mono fun _ h ↦ h.exists)
    have key (U : Set Space) (hU : IsOpen U) (hp : f (pt none) ∈ U) :
        ∃ n, ∃ᶠ m in atTop, base (i, n, m) ∈ U := by
      obtain ⟨n, hn, hn'⟩ :=
        (h.and_eventually (mem_none.mp (isOpen_iff.mp (hU.preimage hf) none hp) i)).exists
      exact ⟨n, (hn.and_eventually hn').mono fun m hm ↦ by simpa [he hm.1] using hm.2⟩
    have hy : f (pt none) ∈ A := hA _
    generalize hfy : f (pt none) = y at key hy
    induction y using FilterExtension.rec' with
    | h d =>
      obtain ⟨n, hn⟩ := key _ (isOpen_base d) rfl
      refine Nat.frequently_atTop_iff_infinite.mp hn ((finite_singleton d.2.2).subset ?_)
      intro m hm
      rw [← base_injective hm]
      rfl
    | h' k =>
      cases k with
      | none => exact hj hy
      | some k =>
        have hk (i k : ZMod 3) : k = i ∨ k = i + 1 ∨ k ≠ i ∧ k - 1 ≠ i := by decide +revert
        rcases hk i k with rfl | rfl | hk
        · exact ne_of_columns hf h₂ hfy
        · exact ne_of_selectors hf h₁ hfy
        · obtain ⟨n, hn⟩ := key _ (isOpen_insert (j := some k) (E := {d | d.1 ≠ i})
            (mem_some.mpr ⟨fun n ↦ .of_forall fun m ↦ hk.1, .of_forall fun n m ↦ hk.2⟩))
            (mem_insert _ _)
          obtain ⟨m, hm | ⟨d, hd, hm⟩⟩ := hn.exists
          · exact base_ne_pt _ _ hm
          · exact hd (base_injective hm ▸ rfl)

end TopologyByExample.ArensFortTriangle
