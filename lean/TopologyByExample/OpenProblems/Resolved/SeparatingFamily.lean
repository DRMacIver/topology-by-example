/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Theorems.LutzerGDeltaDiagonal
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
import TopologyByExample.Theorems.LeafBundle022

/-!
# Continuous separating functions on linearly ordered spaces

Let `X` be a linearly ordered space with a dense set `⋃ Dₙ`, where the sets `Dₙ` are closed,
discrete and increasing, and let `Ψ : (X² ∖ Δ) × X → ℝ` be continuous with
`Ψ((x, y), x) ≠ Ψ((x, y), y)`. We show that `X` has a `G_δ` diagonal, so it is metrizable by
Lutzer's theorem.

A jump is a pair `a < b` with nothing in between. For a jump outside `⋃ Dₙ` the continuity of `Ψ`
near `((a, b), a)` and `((a, b), b)` holds with an error `1 / (k + 1)` up to points of some `Dₙ` to
the left of `a` and to the right of `b`. If a convex component of the complement of `Dₙ` contained
two such jumps `(a, b)` and `(c, d)` with the same `n` and `k`, then the values of
`Ψ((a, d), ·)` at `a` and `b` would be both far apart and close to each other. So every component
contains at most one of them and can be cut there into two open pieces. These pieces, together with
shrinking disjoint neighbourhoods of the points of `Dₙ`, form countably many open covers which
separate all pairs of points. This settles TBE-OP-2227, a question of Bennett and Lutzer after work
of Gruenhage and Zenor.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SeparatingFamily

section ClosedDiscrete

variable {X : Type} [TopologicalSpace X]

/-- The set is closed and discrete. -/
private def CD (S : Set X) : Prop := ∀ x, Disjoint (𝓝[≠] x) (𝓟 S)

private theorem CD.mono {S T : Set X} (h : CD T) (hST : S ⊆ T) : CD S := fun x =>
  (h x).mono_right (principal_mono.mpr hST)

private theorem CD.union {S T : Set X} (hS : CD S) (hT : CD T) : CD (S ∪ T) := fun x => by
  rw [← sup_principal, disjoint_sup_right]
  exact ⟨hS x, hT x⟩

private theorem CD.isClosed {S : Set X} (h : CD S) : IsClosed S :=
  (isClosed_and_discrete_iff.mpr h).1

private theorem CD.partial {D : ℕ → Set X} (h : ∀ n, CD (D n)) (n : ℕ) :
    CD (⋃ i ∈ Finset.range (n + 1), D i) := by
  induction n with
  | zero => simpa using h 0
  | succ n ih =>
    rw [Finset.range_add_one, Finset.set_biUnion_insert]
    exact (h _).union ih

end ClosedDiscrete

section Line

variable {X : Type} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

private theorem isOpen_component {H : Set X} (hH : IsOpen H) (x : X) :
    IsOpen (ordConnectedComponent H x) := by
  refine isOpen_iff_mem_nhds.mpr fun y hy => ?_
  rw [ordConnectedComponent_eq hy]
  exact ordConnectedComponent_mem_nhds.mpr (hH.mem_nhds (ordConnectedComponent_subset hy))

/-- In a dense set there are points as close to the right end of a jump as we wish. -/
private theorem exists_right {E : Set X} (hE : Dense E) {a b : X} (hab : a < b)
    (hj : ∀ c, a < c → ¬ c < b) (hb : b ∉ E) {U : Set X} (hU : U ∈ 𝓝 b) :
    ∃ t ∈ E, b < t ∧ ∀ y, b ≤ y → y < t → y ∈ U := by
  let V : Set X := ordConnectedComponent (interior U ∩ Ioi a) b
  have hbV : b ∈ interior U ∩ Ioi a := ⟨mem_interior_iff_mem_nhds.mpr hU, hab⟩
  have hV : IsOpen V := isOpen_component (isOpen_interior.inter isOpen_Ioi) b
  have hbV' : b ∈ V := self_mem_ordConnectedComponent.mpr hbV
  have hne : (V \ {b}).Nonempty := by
    by_contra h
    have : V = {b} := by
      refine Subset.antisymm (fun y hy => ?_) (singleton_subset_iff.mpr hbV')
      by_contra hyb
      exact h ⟨y, hy, hyb⟩
    obtain ⟨d, hd, hdE⟩ := hE.inter_open_nonempty V hV ⟨b, hbV'⟩
    rw [this] at hd
    exact hb (mem_singleton_iff.mp hd ▸ hdE)
  obtain ⟨t, ⟨htV, htb⟩, htE⟩ := hE.inter_open_nonempty _ (hV.sdiff isClosed_singleton) hne
  have hat : a < t := (ordConnectedComponent_subset htV).2
  have hbt : b < t := (not_lt.mp (hj t hat)).lt_of_ne fun h => htb h.symm
  refine ⟨t, htE, hbt, fun y hy hyt => interior_subset ?_⟩
  exact (ordConnectedComponent_subset
    ((inferInstance : OrdConnected V).out hbV' htV ⟨hy, hyt.le⟩)).1

private theorem exists_left {E : Set X} (hE : Dense E) {a b : X} (hab : a < b)
    (hj : ∀ c, a < c → ¬ c < b) (ha : a ∉ E) {U : Set X} (hU : U ∈ 𝓝 a) :
    ∃ t ∈ E, t < a ∧ ∀ y, t < y → y ≤ a → y ∈ U := by
  let V : Set X := ordConnectedComponent (interior U ∩ Iio b) a
  have haV : a ∈ interior U ∩ Iio b := ⟨mem_interior_iff_mem_nhds.mpr hU, hab⟩
  have hV : IsOpen V := isOpen_component (isOpen_interior.inter isOpen_Iio) a
  have haV' : a ∈ V := self_mem_ordConnectedComponent.mpr haV
  have hne : (V \ {a}).Nonempty := by
    by_contra h
    have : V = {a} := by
      refine Subset.antisymm (fun y hy => ?_) (singleton_subset_iff.mpr haV')
      by_contra hya
      exact h ⟨y, hy, hya⟩
    obtain ⟨d, hd, hdE⟩ := hE.inter_open_nonempty V hV ⟨a, haV'⟩
    rw [this] at hd
    exact ha (mem_singleton_iff.mp hd ▸ hdE)
  obtain ⟨t, ⟨htV, hta⟩, htE⟩ := hE.inter_open_nonempty _ (hV.sdiff isClosed_singleton) hne
  have htb : t < b := (ordConnectedComponent_subset htV).2
  have hta' : t < a := (not_lt.mp fun h => hj t h htb).lt_of_ne hta
  refine ⟨t, htE, hta', fun y hy hya => interior_subset ?_⟩
  exact (ordConnectedComponent_subset
    ((inferInstance : OrdConnected V).out htV haV' ⟨hy.le, hya⟩)).1

variable {D : ℕ → Set X}

private theorem isGδ_singleton' (hD : ∀ n, CD (D n)) (hd : Dense (⋃ n, D n)) (x : X) :
    IsGδ {x} := by
  let C (m : ℕ) : Set X := ordConnectedComponent (D m \ {x})ᶜ x
  have hC (m : ℕ) : IsOpen (C m) :=
    isOpen_component ((hD m).mono sdiff_subset).isClosed.isOpen_compl x
  let S : Set X := ⋂ m, C m
  have hxS : x ∈ S := mem_iInter.mpr fun m =>
    self_mem_ordConnectedComponent.mpr fun h => h.2 rfl
  have key {u v : X} (hu : u ∈ S) (hv : v ∈ S) (hxu : x ≤ u ∨ v ≤ x) (huv : (Ioo u v).Nonempty) :
      False := by
    obtain ⟨d, hd, hdD⟩ := hd.inter_open_nonempty _ isOpen_Ioo huv
    obtain ⟨m, hm⟩ := mem_iUnion.mp hdD
    have h1 : d ∈ C m := (inferInstance : OrdConnected (C m)).out (mem_iInter.mp hu m)
      (mem_iInter.mp hv m) ⟨hd.1.le, hd.2.le⟩
    refine ordConnectedComponent_subset h1 ⟨hm, ?_⟩
    rintro rfl
    rcases hxu with h | h
    · exact hd.1.not_ge h
    · exact hd.2.not_ge h
  have h1 : (S ∩ Ioi x).Subsingleton := by
    have h {u v : X} (hu : u ∈ S ∩ Ioi x) (hv : v ∈ S ∩ Ioi x) : ¬ u < v := fun huv =>
      key hxS hv.1 (Or.inl le_rfl) ⟨u, hu.2, huv⟩
    exact fun u hu v hv => le_antisymm (not_lt.mp (h hv hu)) (not_lt.mp (h hu hv))
  have h2 : (S ∩ Iio x).Subsingleton := by
    have h {u v : X} (hu : u ∈ S ∩ Iio x) (hv : v ∈ S ∩ Iio x) : ¬ u < v := fun huv =>
      key hu.1 hxS (Or.inr le_rfl) ⟨v, huv, hv.2⟩
    exact fun u hu v hv => le_antisymm (not_lt.mp (h hv hu)) (not_lt.mp (h hu hv))
  have hfin : (S \ {x}).Finite := (h1.finite.union h2.finite).subset fun y hy =>
    (lt_or_gt_of_ne hy.2).elim (fun h => Or.inr ⟨hy.1, h⟩) fun h => Or.inl ⟨hy.1, h⟩
  have he : {x} = S ∩ (S \ {x})ᶜ := by
    ext y
    constructor
    · rintro rfl
      exact ⟨hxS, fun h => h.2 rfl⟩
    · rintro ⟨hy, hy'⟩
      by_contra h
      exact hy' ⟨hy, h⟩
  rw [he]
  exact (IsGδ.iInter_of_isOpen hC).inter hfin.isClosed.isOpen_compl.isGδ

/-- Neighbourhoods of the points of a closed discrete set that separate all pairs of points. -/
private theorem exists_nbhds (hD : ∀ n, CD (D n)) (hd : Dense (⋃ n, D n)) (n : ℕ) :
    ∃ O : ℕ → D n → Set X, (∀ m e, IsOpen (O m e)) ∧ (∀ m e, e.val ∈ O m e) ∧
      ∀ x y, (∀ m, ∃ e, x ∈ O m e ∧ y ∈ O m e) → x = y := by
  have : GeneralizedOrderedSpace X := ⟨inferInstance, fun x U hU => by
    obtain ⟨V, hV, hVc, hxV, hVU⟩ := exists_isOpen_ordConnected_mem_subset
      isOpen_interior (mem_interior_iff_mem_nhds.mpr hU)
    exact ⟨V, hV.mem_nhds hxV, hVc, hVU.trans interior_subset⟩⟩
  have : MonotonicallyNormalSpace X := SatV2.monotonicallyNormal_of_generalizedOrdered
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  obtain ⟨U, hUo, hU, hUd⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
    (fun e : D n => {e.val}) (fun _ => isClosed_singleton) (by
      intro x
      obtain ⟨V, hV, hVo, hxV⟩ := mem_nhds_iff.mp (mem_nhdsWithin_iff_exists_mem_nhds_inter.mp
        (disjoint_principal_right.mp (hD n x))).choose_spec.1
      have hsub := (mem_nhdsWithin_iff_exists_mem_nhds_inter.mp
        (disjoint_principal_right.mp (hD n x))).choose_spec.2
      have hx {i : D n} (hi : (V ∩ {i.val}).Nonempty) : i.val = x := by
        obtain ⟨_, hiV, rfl⟩ := hi
        by_contra h
        exact hsub ⟨hV hiV, h⟩ i.property
      exact ⟨V, hVo, hxV, fun i j hi hj => Subtype.ext ((hx hi).trans (hx hj).symm)⟩)
  have hG (e : D n) : ∃ G : ℕ → Set X, (∀ m, IsOpen (G m)) ∧ {e.val} = ⋂ m, G m :=
    isGδ_iff_eq_iInter_nat.mp (isGδ_singleton' hD hd e.val)
  choose G hGo hG using hG
  refine ⟨fun m e => U e ∩ G e m, fun m e => (hUo e).inter (hGo e m),
    fun m e => ⟨hU e rfl, mem_iInter.mp ((hG e).subset rfl) m⟩, fun x y h => ?_⟩
  choose e hx hy using h
  have he (m : ℕ) : e m = e 0 := by
    by_contra hne
    exact disjoint_left.mp (hUd hne) (hx m).1 (hx 0).1
  have hx' : x ∈ ({(e 0).val} : Set X) := by
    rw [hG]
    exact mem_iInter.mpr fun m => he m ▸ (hx m).2
  have hy' : y ∈ ({(e 0).val} : Set X) := by
    rw [hG]
    exact mem_iInter.mpr fun m => he m ▸ (hy m).2
  exact hx'.trans hy'.symm

/-! ### Cutting components at jumps -/

/-- A jump of the relation `J` lies between the points. -/
private def Cut (J : X → X → Prop) (z w : X) : Prop :=
  ∃ a b, J a b ∧ (z ≤ a ∧ b ≤ w ∨ w ≤ a ∧ b ≤ z)

/-- The part of the component of `z` on the same side of all jumps of `J`. -/
private def cell (J : X → X → Prop) (A : Set X) (z : X) : Set X :=
  {w | w ∈ ordConnectedComponent Aᶜ z ∧ ¬ Cut J z w}

private theorem isOpen_cell {J : X → X → Prop} (hJ : ∀ a b, J a b → a < b ∧ ∀ c, a < c → ¬ c < b)
    {A : Set X} (hA : IsClosed A)
    (huniq : ∀ a b c d, J a b → J c d → a < c → Icc a d ⊆ Aᶜ → False) (z : X) :
    IsOpen (cell J A z) := by
  let C : Set X := ordConnectedComponent Aᶜ z
  have hC : IsOpen C := isOpen_component hA.isOpen_compl z
  have hCc : OrdConnected C := inferInstance
  have hCA : C ⊆ Aᶜ := ordConnectedComponent_subset
  -- a jump between `z` and a point of `C` lies in `C`
  have hin {a b w : X} (hw : w ∈ C) (hab : J a b) (h : z ≤ a ∧ b ≤ w ∨ w ≤ a ∧ b ≤ z) :
      a ∈ C ∧ b ∈ C := by
    have hz : z ∈ C := self_mem_ordConnectedComponent.mpr (hw left_mem_uIcc)
    have hlt := (hJ a b hab).1
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact ⟨hCc.out hz hw ⟨h1, hlt.le.trans h2⟩, hCc.out hz hw ⟨h1.trans hlt.le, h2⟩⟩
    · exact ⟨hCc.out hw hz ⟨h1, hlt.le.trans h2⟩, hCc.out hw hz ⟨h1.trans hlt.le, h2⟩⟩
  have heq {a b c d : X} (hab : J a b) (hcd : J c d) (ha : a ∈ C) (hb : b ∈ C) (hc : c ∈ C)
      (hd : d ∈ C) : a = c ∧ b = d := by
    have hac : a = c := by
      rcases lt_trichotomy a c with h | h | h
      · exact (huniq a b c d hab hcd h ((hCc.out ha hd).trans hCA)).elim
      · exact h
      · exact (huniq c d a b hcd hab h ((hCc.out hc hb).trans hCA)).elim
    refine ⟨hac, ?_⟩
    subst hac
    exact le_antisymm (not_lt.mp fun h => (hJ a b hab).2 d (hJ a d hcd).1 h)
      (not_lt.mp fun h => (hJ a d hcd).2 b (hJ a b hab).1 h)
  by_cases hex : ∃ a b, J a b ∧ a ∈ C ∧ b ∈ C
  · obtain ⟨a, b, hab, ha, hb⟩ := hex
    refine isOpen_iff_mem_nhds.mpr fun w hw => ?_
    have hside (v : X) : v ≤ a ∨ b ≤ v := by
      rcases le_or_gt v a with h | h
      · exact Or.inl h
      · exact Or.inr (not_lt.mp ((hJ a b hab).2 v h))
    rcases hside w with hwa | hbw
    · have hza : z ≤ a := (hside z).resolve_right fun h => hw.2 ⟨a, b, hab, Or.inr ⟨hwa, h⟩⟩
      have hlt := (hJ a b hab).1
      refine mem_of_superset ((hC.inter isOpen_Iio).mem_nhds ⟨hw.1, hwa.trans_lt hlt⟩) ?_
      rintro v ⟨hvC, hvb⟩
      refine ⟨hvC, fun ⟨c, d, hcd, h⟩ => ?_⟩
      obtain ⟨hc, hd⟩ := hin hvC hcd h
      obtain ⟨rfl, rfl⟩ := heq hab hcd ha hb hc hd
      rcases h with ⟨-, h⟩ | ⟨-, h⟩
      · exact absurd (mem_Iio.mp hvb) h.not_gt
      · exact absurd (hza.trans_lt hlt) h.not_gt
    · have hlt := (hJ a b hab).1
      have hbz : b ≤ z := (hside z).resolve_left fun h => hw.2 ⟨a, b, hab, Or.inl ⟨h, hbw⟩⟩
      refine mem_of_superset ((hC.inter isOpen_Ioi).mem_nhds ⟨hw.1, hlt.trans_le hbw⟩) ?_
      rintro v ⟨hvC, hav⟩
      refine ⟨hvC, fun ⟨c, d, hcd, h⟩ => ?_⟩
      obtain ⟨hc, hd⟩ := hin hvC hcd h
      obtain ⟨rfl, rfl⟩ := heq hab hcd ha hb hc hd
      rcases h with ⟨h, -⟩ | ⟨h, -⟩
      · exact absurd (hlt.trans_le hbz) h.not_gt
      · exact absurd (mem_Ioi.mp hav) h.not_gt
  · have : cell J A z = C := by
      refine Subset.antisymm (fun w hw => hw.1) fun w hw => ⟨hw, fun ⟨a, b, hab, h⟩ => ?_⟩
      exact hex ⟨a, b, hab, hin hw hab h⟩
    rw [this]
    exact hC

/-! ### The covers -/

variable {φ : X → X → X → ℝ}

/-- Jumps at which `φ` varies little and distinguishes the end points, up to points of `A`. -/
private def Good (φ : X → X → X → ℝ) (A : Set X) (ε : ℝ) (a b : X) : Prop :=
  (a < b ∧ ∀ c, a < c → ¬ c < b) ∧ ∃ s ∈ A, ∃ t ∈ A, s < a ∧ b < t ∧
    (∀ y, b ≤ y → y < t → ε < |φ a y a - φ a y b|) ∧
    ∀ x z w, s < x → x ≤ a → s < z → z ≤ a → s < w → w ≤ a → |φ x b z - φ x b w| < ε

omit [TopologicalSpace X] [OrderTopology X] in
private theorem Good.unique {A : Set X} {ε : ℝ} {a b c d : X} (h : Good φ A ε a b)
    (h' : Good φ A ε c d) (hac : a < c) (hA : Icc a d ⊆ Aᶜ) : False := by
  obtain ⟨⟨hab, hj⟩, -, -, t, ht, -, hbt, h1, -⟩ := h
  obtain ⟨⟨hcd, -⟩, s, hs, -, -, hsc, -, -, h2⟩ := h'
  have hbc : b ≤ c := not_lt.mp (hj c hac)
  have hdt : d < t := by
    by_contra h
    exact hA ⟨hab.le.trans hbt.le, not_lt.mp h⟩ ht
  have hsa : s < a := by
    by_contra h
    exact hA ⟨not_lt.mp h, hsc.le.trans hcd.le⟩ hs
  exact lt_asymm (h1 d (hbc.trans hcd.le) hdt)
    (h2 a a b hsa hac.le hsa hac.le (hsa.trans hab) hbc)

private theorem exists_good (hm : Monotone D) (hd : Dense (⋃ n, D n))
    (hφ : ∀ x y z, x ≠ y → ContinuousAt (fun p : X × X × X => φ p.1 p.2.1 p.2.2) (x, y, z))
    (hne : ∀ x y, x ≠ y → φ x y x ≠ φ x y y) {a b : X} (hab : a < b)
    (hj : ∀ c, a < c → ¬ c < b) (ha : a ∉ ⋃ n, D n) (hb : b ∉ ⋃ n, D n) :
    ∃ n k : ℕ, Good φ (D n) (1 / ((k : ℝ) + 1)) a b := by
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr (hne a b hab.ne)))
  have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 1) := Nat.one_div_pos_of_nat
  have h1 : ∀ᶠ y in 𝓝 b, 1 / ((k : ℝ) + 1) < |φ a y a - φ a y b| := by
    have hc (z : X) : ContinuousAt (fun y => φ a y z) b :=
      ContinuousAt.comp (f := fun y : X => (a, y, z)) (hφ a b z hab.ne)
        (by fun_prop : Continuous fun y : X => (a, y, z)).continuousAt
    exact ((hc a).sub (hc b)).abs.eventually (lt_mem_nhds hk)
  have h2 : ∀ᶠ p : X × X in 𝓝 a ×ˢ 𝓝 a, |φ p.1 b p.2 - φ a b a| < 1 / ((k : ℝ) + 1) / 2 := by
    have hc : ContinuousAt (fun p : X × X => φ p.1 b p.2) (a, a) :=
      ContinuousAt.comp (g := fun p : X × X × X => φ p.1 p.2.1 p.2.2)
        (f := fun p : X × X => (p.1, b, p.2)) (x := (a, a)) (hφ a b a hab.ne)
        (by fun_prop : Continuous fun p : X × X => (p.1, b, p.2)).continuousAt
    rw [← nhds_prod_eq]
    exact hc.eventually (Metric.ball_mem_nhds (φ a b a) (half_pos hpos))
  obtain ⟨U, hU, hU'⟩ := eventually_prod_self_iff
    (r := fun x z => |φ x b z - φ a b a| < 1 / ((k : ℝ) + 1) / 2).mp h2
  obtain ⟨t, htE, hbt, ht⟩ := exists_right hd hab hj hb h1
  obtain ⟨s, hsE, hsa, hs⟩ := exists_left hd hab hj ha hU
  obtain ⟨i, hi⟩ := mem_iUnion.mp hsE
  obtain ⟨j, hj'⟩ := mem_iUnion.mp htE
  refine ⟨max i j, k, ⟨hab, hj⟩, s, hm (le_max_left i j) hi, t, hm (le_max_right i j) hj',
    hsa, hbt, ht, fun x z w hx hx' hz hz' hw hw' => ?_⟩
  have h3 := hU' x (hs x hx hx') z (hs z hz hz')
  have h4 := hU' x (hs x hx hx') w (hs w hw hw')
  rw [abs_sub_comm] at h4
  calc |φ x b z - φ x b w| ≤ |φ x b z - φ a b a| + |φ a b a - φ x b w| := abs_sub_le _ _ _
    _ < 1 / ((k : ℝ) + 1) := by linarith

private theorem isGδ_diagonal (hD : ∀ n, CD (D n)) (hm : Monotone D) (hd : Dense (⋃ n, D n))
    (hφ : ∀ x y z, x ≠ y → ContinuousAt (fun p : X × X × X => φ p.1 p.2.1 p.2.2) (x, y, z))
    (hne : ∀ x y, x ≠ y → φ x y x ≠ φ x y y) : IsGδ (diagonal X) := by
  choose O hOo hO hOs using exists_nbhds hD hd
  let V (n k : ℕ) (z : X) : Set X := cell (Good φ (D n) (1 / ((k : ℝ) + 1))) (D n) z
  have hV (n k : ℕ) (z : X) : IsOpen (V n k z) := isOpen_cell (fun a b h => h.1)
    (hD n).isClosed (fun a b c d h h' => h.unique h') z
  let W (p : ℕ × ℕ × ℕ) : Set (X × X) :=
    (⋃ z ∈ (D p.1)ᶜ, V p.1 p.2.1 z ×ˢ V p.1 p.2.1 z) ∪
      ⋃ e, O p.1 p.2.2 e ×ˢ O p.1 p.2.2 e
  have hW (p : ℕ × ℕ × ℕ) : IsOpen (W p) :=
    (isOpen_biUnion fun z _ => (hV _ _ z).prod (hV _ _ z)).union
      (isOpen_iUnion fun e => (hOo _ _ e).prod (hOo _ _ e))
  have hlt {x y : X} (hxy : x < y) : ∃ p, (x, y) ∉ W p := by
    -- some family of cells separates the points
    obtain ⟨n, k, hnk⟩ : ∃ n k, ∀ z, ¬ (x ∈ V n k z ∧ y ∈ V n k z) := by
      by_cases hex : (Ioo x y).Nonempty
      · obtain ⟨d, hd', hdD⟩ := hd.inter_open_nonempty _ isOpen_Ioo hex
        obtain ⟨n, hn⟩ := mem_iUnion.mp hdD
        refine ⟨n, 0, fun z ⟨hx, hy⟩ => ?_⟩
        exact ordConnectedComponent_subset ((inferInstance :
          OrdConnected (ordConnectedComponent (D n)ᶜ z)).out hx.1 hy.1 ⟨hd'.1.le, hd'.2.le⟩) hn
      · by_cases hxD : x ∈ ⋃ n, D n
        · obtain ⟨n, hn⟩ := mem_iUnion.mp hxD
          exact ⟨n, 0, fun z h => ordConnectedComponent_subset h.1.1 hn⟩
        by_cases hyD : y ∈ ⋃ n, D n
        · obtain ⟨n, hn⟩ := mem_iUnion.mp hyD
          exact ⟨n, 0, fun z h => ordConnectedComponent_subset h.2.1 hn⟩
        have hj : ∀ c, x < c → ¬ c < y := fun c h1 h2 => hex ⟨c, h1, h2⟩
        obtain ⟨n, k, hg⟩ := exists_good hm hd hφ hne hxy hj hxD hyD
        refine ⟨n, k, fun z ⟨hx, hy⟩ => ?_⟩
        rcases le_or_gt z x with h | h
        · exact hy.2 ⟨x, y, hg, Or.inl ⟨h, le_rfl⟩⟩
        · exact hx.2 ⟨x, y, hg, Or.inr ⟨le_rfl, not_lt.mp (hj z h)⟩⟩
    by_contra! hall
    refine hxy.ne (hOs n x y fun m => ?_)
    rcases hall (n, k, m) with h | h
    · obtain ⟨z, -, hz⟩ := mem_iUnion₂.mp h
      exact (hnk z hz).elim
    · exact mem_iUnion.mp h
  have hsymm {x y : X} {p : ℕ × ℕ × ℕ} (h : (x, y) ∈ W p) : (y, x) ∈ W p := by
    rcases h with h | h
    · obtain ⟨z, hz, h⟩ := mem_iUnion₂.mp h
      exact Or.inl (mem_iUnion₂.mpr ⟨z, hz, h.2, h.1⟩)
    · obtain ⟨e, h⟩ := mem_iUnion.mp h
      exact Or.inr (mem_iUnion.mpr ⟨e, h.2, h.1⟩)
  have he : diagonal X = ⋂ p, W p := by
    refine Subset.antisymm ?_ ?_
    · rintro ⟨x, y⟩ h
      obtain rfl : x = y := h
      refine mem_iInter.mpr fun ⟨n, k, m⟩ => ?_
      by_cases hx : x ∈ D n
      · exact Or.inr (mem_iUnion.mpr ⟨⟨x, hx⟩, hO n m ⟨x, hx⟩, hO n m ⟨x, hx⟩⟩)
      · have hxV : x ∈ V n k x := by
          refine ⟨self_mem_ordConnectedComponent.mpr hx, fun ⟨a, b, hab, h⟩ => ?_⟩
          rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · exact absurd (h2.trans h1) (not_le.mpr hab.1.1)
          · exact absurd (h2.trans h1) (not_le.mpr hab.1.1)
        exact Or.inl (mem_iUnion₂.mpr ⟨x, hx, hxV, hxV⟩)
    · rintro ⟨x, y⟩ h
      by_contra hxy
      rcases lt_or_gt_of_ne (show x ≠ y from hxy) with h' | h'
      · obtain ⟨p, hp⟩ := hlt h'
        exact hp (mem_iInter.mp h p)
      · obtain ⟨p, hp⟩ := hlt h'
        exact hp (hsymm (mem_iInter.mp h p))
  rw [he]
  exact .iInter_of_isOpen hW

end Line

/-- A linearly ordered space with a σ-closed-discrete dense set and a continuous function
separating the points of every pair is metrizable. -/
theorem op2227 : Opit2Ch01To17.GruenhageZenorLOTSSigmaClosedDiscreteDenseContinuousSep := by
  classical
  rintro X _ ⟨o, ho⟩ ⟨D, hD, hd⟩ ⟨Ψ, hΨ, hne⟩
  let φ (x y z : X) : ℝ := if h : x ≠ y then Ψ (⟨(x, y), h⟩, z) else 0
  have hφ (x y z : X) (h : x ≠ y) : φ x y z = Ψ (⟨(x, y), h⟩, z) := dite_eq_left h
  let E (n : ℕ) : Set X := ⋃ i ∈ Finset.range (n + 1), D i
  have hE (n : ℕ) : CD (E n) := CD.partial (fun n => isClosed_and_discrete_iff.mp (hD n)) n
  have hm : Monotone E := fun m n hmn => biUnion_subset_biUnion_left
    fun i hi => Finset.mem_range.mpr ((Finset.mem_range.mp hi).trans_le (Nat.succ_le_succ hmn))
  have hEd : Dense (⋃ n, E n) := hd.mono (iUnion_mono fun n =>
    subset_biUnion_of_mem (u := D) (Finset.self_mem_range_succ n))
  refine LutzerGDeltaDiagonal.metrizableSpace (isGδ_diagonal (φ := φ) hE hm hEd ?_ ?_)
  · intro x y z h
    let e : {p : X × X // p.1 ≠ p.2} × X → X × X × X := fun p => (p.1.val.1, p.1.val.2, p.2)
    have ho : IsOpen {p : X × X × X | p.1 ≠ p.2.1} :=
      isOpen_ne_fun continuous_fst (continuous_fst.comp continuous_snd)
    have hc : ContinuousOn (fun p : X × X × X => φ p.1 p.2.1 p.2.2) {p | p.1 ≠ p.2.1} := by
      refine continuousOn_iff_continuous_domRestrict.mpr ?_
      have : Continuous fun p : {p : X × X × X | p.1 ≠ p.2.1} =>
          Ψ (⟨(p.val.1, p.val.2.1), p.property⟩, p.val.2.2) :=
        hΨ.comp (by fun_prop)
      exact this.congr fun p => (hφ _ _ _ p.property).symm
    exact hc.continuousAt (ho.mem_nhds h)
  · intro x y h
    rw [hφ x y x h, hφ x y y h]
    exact hne ⟨(x, y), h⟩

end TopologyByExample.OpenProblems.Resolved.SeparatingFamily
