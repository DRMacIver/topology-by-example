/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.MeasurableSpace.Basic
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Sequentially continuous two-valued maps on cubes

An argument from *Sequentially continuous mappings of product spaces*, Theorem 2.4.
A sequentially clopen test separating a set from all its finite subsets gives a
countably complete free ultrafilter. The same argument works for the subspace
of measurable supports if the measurable cuts determine a point from the
selected fibres of maps into sets below measurable size. Taking the discrete
sigma algebra recovers the full cube theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample
namespace SequentialCube

variable {I : Type} [MeasurableSpace I] [MeasurableSingletonClass I] {P : Set I → Prop}

private structure Stable (P : Set I → Prop) : Prop where
  meas : ∀ s, P s → MeasurableSet s
  limit : ∀ (s : ℕ → Set I) (a : Set I), (∀ n, MeasurableSet (s n)) →
    (∀ i, ∀ᶠ n in atTop, i ∈ s n ↔ i ∈ a) →
    ∀ᶠ n in atTop, P (s n) ↔ P a

omit [MeasurableSpace I] [MeasurableSingletonClass I] in
private theorem down {s : ℕ → Set I} (hs : Antitone s) (i : I) :
    ∀ᶠ n in atTop, i ∈ s n ↔ i ∈ ⋂ j, s j := by
  by_cases h : i ∈ ⋂ j, s j
  · exact Eventually.of_forall fun n ↦ iff_of_true (mem_iInter.mp h n) h
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr h)
  exact (eventually_ge_atTop n).mono fun _ hlo ↦ iff_of_false (fun hi ↦ hn (hs hlo hi)) h

private theorem finite_limit {a : Set I} (hp : Stable P)
    {s : Set I} (hf : ∀ b, a ⊆ b → b ⊆ s → (b \ a).Finite → ¬ P b)
    (hma : MeasurableSet a) (ha : a ⊆ s) (hs : (s \ a).Countable) : ¬ P s := by
  classical
  have := hs.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (s \ a : Set I)
  let t (n : ℕ) := a ∪ Subtype.val '' (e ⁻¹' Iic n)
  have ht (i : I) : ∀ᶠ n in atTop, i ∈ t n ↔ i ∈ s := by
    by_cases hi : i ∈ s
    · by_cases h : i ∈ a
      · exact Eventually.of_forall fun _ ↦ iff_of_true (Or.inl h) hi
      let x : ↥(s \ a) := ⟨i, hi, h⟩
      exact (eventually_ge_atTop (e x)).mono fun _ hx ↦
        iff_of_true (Or.inr ⟨x, hx, rfl⟩) hi
    · refine Eventually.of_forall fun n ↦ iff_of_false ?_ hi
      rintro (h|⟨x, _, rfl⟩)
      · exact hi (ha h)
      · exact hi x.property.1
  obtain ⟨n, hn⟩ := (hp.limit t s (fun n ↦ hma.union
    (((finite_Iic n).preimage he.injOn).image Subtype.val).measurableSet) ht).exists
  have sub : t n ⊆ s := union_subset ha (image_subset_iff.mpr (fun x _ ↦ x.property.1))
  exact fun h ↦ hf (t n) subset_union_left sub
    ((((finite_Iic n).preimage he.injOn).image Subtype.val).subset
      fun i hi ↦ hi.1.resolve_left hi.2) (hn.mpr h)

private structure Gap (P : Set I → Prop) where
  a : Set I
  d : Set I
  ma : MeasurableSet a
  sub : a ⊆ d
  pos : P d
  neg : ∀ b, a ⊆ b → b ⊆ d → (b \ a).Finite → ¬ P b

private theorem overlap (hp : Stable P) (g : Gap P) :
    ∃ b, g.a ⊆ b ∧ b ⊆ g.d ∧ P b ∧
      ∀ s t, g.a ⊆ s → g.a ⊆ t → s ⊆ b → t ⊆ b → P s → P t →
        ¬ ((s ∩ t) \ g.a).Finite := by
  classical
  by_contra! h
  let T := {b : Set I // g.a ⊆ b ∧ b ⊆ g.d ∧ P b}
  choose u v hu hv hub hvb hpu hpv hfin using fun b : T ↦
    h b.val b.property.1 b.property.2.1 b.property.2.2
  let step (b : T) : T := ⟨u b, hu b, (hub b).trans b.property.2.1, hpu b⟩
  let r (n : ℕ) := step^[n] (⟨g.d, g.sub, Subset.rfl, g.pos⟩ : T)
  have hr (n : ℕ) : (r (n+1)).val = u (r n) := by simp [r, Function.iterate_succ_apply', step]
  let s (n : ℕ) := (r n).val
  have hs : Antitone s := antitone_nat_of_succ_le fun n ↦ by
    change (r (n+1)).val ⊆ _
    rw [hr]
    exact hub _
  let E := ⋃ n : ℕ, ((u (r n) ∩ v (r n)) \ g.a)
  have hE : E.Countable := countable_iUnion fun n ↦ (hfin _).countable
  have := hE.to_subtype
  let c (n : ℕ) (i : E) := decide (i.val ∈ v (r n))
  obtain ⟨l, φ, hφ, hl⟩ := CompactSpace.tendsto_subseq c
  let L := g.a ∪ {i | ∃ hi : i ∈ E, l ⟨i, hi⟩ = true}
  have ha : g.a ⊆ L := subset_union_left
  have ht (i : I) : ∀ᶠ n in atTop, i ∈ v (r (φ n)) ↔ i ∈ L := by
    by_cases hai : i ∈ g.a
    · exact Eventually.of_forall fun n ↦ iff_of_true (hv _ hai) (ha hai)
    by_cases hei : i ∈ E
    · have hh := tendsto_pi_nhds.mp hl ⟨i, hei⟩
      rw [nhds_discrete, tendsto_pure] at hh
      filter_upwards [hh] with n hn
      change decide (i ∈ v (r (φ n))) = _ at hn
      simp [L, hai, hei, ← hn]
    have hno : i ∉ L := by simp [L, hai, hei]
    by_cases hi : ∀ j, i ∈ s j
    · refine Eventually.of_forall fun n ↦ iff_of_false (fun hit ↦ hei ?_) hno
      have hx : i ∈ (r (φ n + 1)).val := hi _
      rw [hr] at hx
      exact mem_iUnion.mpr ⟨φ n, ⟨hx, hit⟩, hai⟩
    obtain ⟨j, hj⟩ := not_forall.mp hi
    filter_upwards [hφ.tendsto_atTop (eventually_ge_atTop j)] with n hn
    exact iff_of_false (fun hit ↦ hj (hs hn (hvb _ hit))) hno
  have hL : L ⊆ g.d := by
    intro i hi
    obtain ⟨n, hn⟩ := (ht i).exists
    exact (r (φ n)).property.2.1 (hvb _ (hn.mpr hi))
  obtain ⟨n, hn⟩ := (hp.limit _ L (fun n ↦ hp.meas _ (hpv _)) ht).exists
  exact finite_limit hp (fun b hb hb' ↦ g.neg b hb (hb'.trans hL)) g.ma ha
    (hE.mono fun i hi ↦ (hi.1.resolve_left hi.2).choose) (hn.mp (hpv _))

private def test (g : Gap P) (s : Set I) := P (g.a ∪ (s ∩ g.d))

private structure Prime (g : Gap P) : Prop where
  mono : ∀ s t, MeasurableSet t → s ⊆ t → test g s → test g t
  disjoint : ∀ s t, Disjoint s t → test g s → ¬test g t
  join : ∀ s t, MeasurableSet s → MeasurableSet t → Disjoint s t →
    test g (s ∪ t) → test g s ∨ test g t

private theorem advance (hp : Stable P) (h : ∀ g : Gap P, ¬ Prime g) (g : Gap P) :
    ∃ k : Gap P, ∃ t, MeasurableSet t ∧ g.a ⊆ k.a ∧ k.d ⊆ g.d ∧
      g.a ⊆ t ∧ t ⊆ g.d ∧ ¬ P t ∧ k.d \ k.a ⊆ t := by
  obtain ⟨d, had, hdd, hd, hi⟩ := overlap hp g
  let v : Gap P := ⟨g.a, d, g.ma, had, hd, fun x ha hx ↦ g.neg x ha (hx.trans hdd)⟩
  have ds (s t : Set I) (hst : Disjoint s t) (hs : test v s) (ht : test v t) : False := by
    have hu (z : Set I) : g.a ∪ (z ∩ d) ⊆ d := union_subset had inter_subset_right
    apply hi _ _ subset_union_left subset_union_left (hu s) (hu t) hs ht
    exact (finite_empty).subset fun i h' ↦
      (disjoint_left.mp hst (h'.1.1.resolve_left h'.2).1 (h'.1.2.resolve_left h'.2).1).elim
  have hj : ¬ ∀ s t, MeasurableSet s → MeasurableSet t → Disjoint s t →
      test v (s ∪ t) → test v s ∨ test v t := by
    intro hj
    refine h v ⟨?_, ds, hj⟩
    intro s t mt hst hs
    have hu : test v (t ∪ tᶜ) := by simpa [test, v, union_eq_self_of_subset_left had]
    exact (hj _ _ mt mt.compl disjoint_compl_right hu).resolve_right
      (ds _ _ (disjoint_compl_right.mono_left hst) hs)
  push Not at hj
  obtain ⟨s, t, ms, mt, hst, hj, hs, ht⟩ := hj
  have md := hp.meas d hd
  have mx := g.ma.union (ms.inter md)
  have my := g.ma.union (mt.inter md)
  let x := g.a ∪ (s ∩ d)
  let y := g.a ∪ (t ∩ d)
  let z := g.a ∪ ((s ∪ t) ∩ d)
  have ax : g.a ⊆ x := subset_union_left
  have ay : g.a ⊆ y := subset_union_left
  have zb : z ⊆ d := union_subset had inter_subset_right
  have eq : z = x ∪ y := by ext i; simp [x, y, z]; tauto
  have xz : x ⊆ z := eq.symm ▸ subset_union_left
  have yz : y ⊆ z := eq.symm ▸ subset_union_right
  by_cases hx : ∀ w, x ⊆ w → w ⊆ z → (w \ x).Finite → ¬ P w
  · exact ⟨⟨x, z, mx, xz, hj, hx⟩, y, my, ax, zb.trans hdd, ay, (yz.trans zb).trans hdd,
      ht, fun i hi ↦ (show i ∈ x ∪ y from eq ▸ hi.1).resolve_left hi.2⟩
  push Not at hx
  obtain ⟨w, xw, wz, hfw, hw⟩ := hx
  have hy : ∀ u, y ⊆ u → u ⊆ z → (u \ y).Finite → ¬ P u := by
    intro u yu uz hfu hu
    apply hi _ _ (ax.trans xw) (ay.trans yu) (wz.trans zb) (uz.trans zb) hw hu
    refine (hfw.union hfu).subset ?_
    intro i hi
    by_cases hxi : i ∈ x
    · refine Or.inr ⟨hi.1.2, ?_⟩
      intro hyi
      exact disjoint_left.mp hst (hxi.resolve_left hi.2).1 (hyi.resolve_left hi.2).1
    exact Or.inl ⟨hi.1.1, hxi⟩
  exact ⟨⟨y, z, my, yz, hj, hy⟩, x, mx, ay, zb.trans hdd, ax, (xz.trans zb).trans hdd,
    hs, fun i hi ↦ (show i ∈ x ∪ y from eq ▸ hi.1).resolve_right hi.2⟩

private theorem prime_gap (hp : Stable P) (g : Gap P) : ∃ k : Gap P, Prime k := by
  by_contra! h
  choose f t mt ha hd hat htd ht hdt using advance hp h
  let r (n : ℕ) := f^[n] g
  have hr (n : ℕ) : r (n+1) = f (r n) := Function.iterate_succ_apply' _ _ _
  have hA : Monotone (fun n ↦ (r n).a) :=
    monotone_nat_of_le_succ fun n ↦ by simp only [hr]; exact ha _
  have hD : Antitone (fun n ↦ (r n).d) :=
    antitone_nat_of_succ_le fun n ↦ by simp only [hr]; exact hd _
  let D := ⋂ n, (r n).d
  have hT (i : I) : ∀ᶠ n in atTop, i ∈ t (r n) ↔ i ∈ D := by
    by_cases hi : ∃ k, i ∈ (r k).a
    · obtain ⟨k, hk⟩ := hi
      filter_upwards [eventually_ge_atTop k, down hD i] with n hn hn'
      exact iff_of_true (hat _ (hA hn hk)) (hn'.mp ((r n).sub (hA hn hk)))
    push Not at hi
    filter_upwards [down hD i] with n hn
    refine ⟨fun hit ↦ hn.mp (htd _ hit), fun hit ↦ hdt _ ?_⟩
    rw [← hr]
    exact ⟨mem_iInter.mp hit (n+1), hi _⟩
  obtain ⟨n, hx, hy⟩ := ((hp.limit _ _ (fun n ↦ hp.meas _ (r n).pos) (down hD)).and
    (hp.limit _ _ (fun n ↦ mt _) hT)).exists
  exact ht _ (hy.mpr (hx.mp (r n).pos))

/-- A family of choices on measurable cuts is pinned to a single point if
it chooses a fibre of every measurable map to a set below measurable size. -/
@[expose] public def Pinned (I : Type) [MeasurableSpace I] : Prop :=
  ∀ Q : Set I → Prop,
    (∀ s t, MeasurableSet t → s ⊆ t → Q s → Q t) →
    (∀ s, MeasurableSet s → Q s ∨ Q sᶜ) →
    (∀ s t, MeasurableSet s → MeasurableSet t → Q s → Q t → Q (s ∩ t)) →
    (∀ (J : Type) (_ : BelowMeasurable J) (d : I → J),
      (∀ s, MeasurableSet (d ⁻¹' s)) → ∃ j, Q (d ⁻¹' {j})) →
    ∃ i, Q {i}

private theorem no_gap (hp : Stable P) (hi : Pinned I) (g : Gap P) : False := by
  classical
  obtain ⟨v, hv⟩ := prime_gap hp g
  have hu : test v univ := by
    simpa only [test, univ_inter, union_eq_self_of_subset_left v.sub] using v.pos
  have hc (s : Set I) (hs : MeasurableSet s) : ¬ test v sᶜ ↔ test v s := by
    refine ⟨fun h ↦ (hv.join s sᶜ hs hs.compl disjoint_compl_right ?_).resolve_right h,
      hv.disjoint _ _ disjoint_compl_right⟩
    rwa [union_compl_self]
  have hi' (s t : Set I) (ms : MeasurableSet s) (mt : MeasurableSet t)
      (hs : test v s) (ht : test v t) : test v (s ∩ t) := by
    have e : (s ∩ t) ∪ (s \ t) = s := by ext; simp
    exact (hv.join (s ∩ t) (s \ t) (ms.inter mt) (ms.diff mt)
      (disjoint_left.mpr fun _ h h' ↦ h'.2 h.2)
      (e.symm ▸ hs : test v ((s ∩ t) ∪ (s \ t)))).resolve_right
        (fun h ↦ (hc t mt).mpr ht (hv.mono _ _ mt.compl (sdiff_subset_compl _ _) h))
  suffices h : ∃ i, test v {i} by
    obtain ⟨i,hx⟩ := h
    exact v.neg _ subset_union_left (union_subset v.sub inter_subset_right)
      ((finite_singleton i).subset fun _ h ↦ (h.1.resolve_left h.2).1) hx
  apply hi (test v) hv.mono (fun s ms ↦ or_iff_not_imp_right.mpr (hc s ms).mp) hi'
  intro J hj d md
  let l : Filter J := {
    sets := {s | test v (d ⁻¹' s)}
    univ_sets := hu
    sets_of_superset := fun hs hst ↦ hv.mono _ _ (md _) (preimage_mono hst) hs
    inter_sets := fun hs ht ↦ hi' _ _ (md _) (md _) hs ht }
  let u := Ultrafilter.ofComplNotMemIff l (fun s ↦ hc _ (md s))
  refine hj.out u ?_
  constructor
  intro S hS hmem
  let e := enumerateCountable hS univ
  have he (n : ℕ) : e n ∈ l := by
    rcases range_enumerateCountable_subset hS univ (mem_range_self n) with h|h
    · rw [show e n = univ from h]
      exact hu
    exact hmem _ h
  let t (n : ℕ) := ⋂ j ≤ n, e j
  have hm (n : ℕ) : t n ∈ l :=
    (biInter_mem (finite_Iic n)).mpr fun j _ ↦ he j
  have hs : Antitone t := by
    intro n m hnm i h
    exact mem_iInter₂.mpr fun j hj ↦ mem_iInter₂.mp h j (hj.trans hnm)
  let D := ⋂ j, t j
  have ht (i : I) :
      ∀ᶠ n in atTop, i ∈ v.a ∪ (d ⁻¹' t n ∩ v.d) ↔ i ∈ v.a ∪ (d ⁻¹' D ∩ v.d) := by
    filter_upwards [down hs (d i)] with n hn
    simp only [mem_union, mem_inter_iff, mem_preimage, hn, D]
  obtain ⟨n, hn⟩ := (hp.limit _ _ (fun n ↦ v.ma.union ((md _).inter (hp.meas _ v.pos))) ht).exists
  refine hv.mono (d ⁻¹' D) _ (md (⋂₀ S)) (preimage_mono ?_) (hn.mp (hm n))
  intro i hi s h
  obtain ⟨j, rfl⟩ := subset_range_enumerate hS univ h
  exact mem_iInter₂.mp (mem_iInter.mp hi j) j le_rfl

/-- The cube restricted to binary functions with measurable support. -/
@[expose] public def part (I : Type) [MeasurableSpace I] : Set (I → Bool) :=
  {x | MeasurableSet {i | x i = true}}

omit [MeasurableSingletonClass I] in
private theorem finite_test {f : part I → Bool} (hf : SeqContinuous f) (x : part I) :
    ∃ s : Set I, s.Finite ∧ ∀ y : part I, EqOn y.val x.val s →
      {i | y.val i ≠ x.val i}.Finite → f y = f x := by
  classical
  by_contra! h
  let d (y : part I) := {i | y.val i ≠ x.val i}
  obtain ⟨r, hr, hd⟩ := exists_seq_of_forall_finset_exists
    (fun y ↦ (d y).Finite ∧ f y ≠ f x) (fun y z ↦ Disjoint (d y) (d z)) (by
      intro s hs
      obtain ⟨z, he, hz, hn⟩ := h (⋃ y ∈ s, d y)
        (s.finite_toSet.biUnion (fun y hy ↦ (hs y hy).1))
      refine ⟨z, ⟨hz, hn⟩, fun y hy ↦ disjoint_left.mpr fun i hi hi' ↦ ?_⟩
      exact hi' (he (mem_iUnion₂.mpr ⟨y, hy, hi⟩)))
  have ht : Tendsto r atTop (𝓝 x) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_nhds_of_eventually_eq
    by_cases hi : ∃ n, i ∈ d (r n)
    · obtain ⟨n, hn⟩ := hi
      filter_upwards [eventually_gt_atTop n] with m hm
      exact not_ne_iff.mp fun h ↦ disjoint_left.mp (hd n m hm) hn h
    exact Eventually.of_forall fun n ↦ not_ne_iff.mp fun h ↦ hi ⟨n, h⟩
  have hh := hf ht
  rw [nhds_discrete, tendsto_pure] at hh
  obtain ⟨n, hn⟩ := hh.exists
  exact (hr n).2 hn

/-- Sequential continuity suffices on the measurable part of a pinned cube. -/
public theorem continuous_on_part (hi : Pinned I)
    {f : part I → Bool} (hf : SeqContinuous f) : Continuous f := by
  classical
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  obtain ⟨s, hs, h⟩ := finite_test hf x
  apply tendsto_nhds_of_eventually_eq
  have he : ∀ᶠ y in 𝓝 x, ∀ i ∈ s, y.val i = x.val i := by
    refine (eventually_all_finite hs).mpr fun i _ ↦ ?_
    have ht := ((continuous_apply i (A := fun _ : I ↦ Bool)).comp
      (continuous_subtypeVal (p := fun z ↦ z ∈ part I))).tendsto x
    rwa [nhds_discrete (α := Bool), tendsto_pure] at ht
  filter_upwards [he] with y hy
  let z (t : Set I) (i : I) := if i ∈ t then y.val i else x.val i
  have mz (t : Set I) (mt : MeasurableSet t) : z t ∈ part I := by
    have mx : MeasurableSet {i | x.val i = true} := x.property
    have my : MeasurableSet {i | y.val i = true} := y.property
    change MeasurableSet {i | z t i = true}
    rw [show {i | z t i = true} = (t ∩ {i | y.val i = true}) ∪
      (tᶜ ∩ {i | x.val i = true}) from by ext i; by_cases ht : i ∈ t <;> simp [z,ht]]
    exact (mt.inter my).union (mt.compl.inter mx)
  let Q (t : Set I) := ∃ mt : MeasurableSet t, f ⟨z t,mz t mt⟩ ≠ f x
  have hq : Stable Q := by
    refine ⟨fun _ h ↦ h.choose,?_⟩
    intro t a mt ht
    have ma : MeasurableSet a := by
      have ha : a = ⋃ n, ⋂ m ≥ n, t m := by
        ext i
        obtain ⟨k,hk⟩ := eventually_atTop.1 (ht i)
        exact ⟨fun hi ↦ mem_iUnion.mpr ⟨k,mem_iInter₂.mpr fun m hm ↦ (hk m hm).mpr hi⟩,
          fun hi ↦ by
            obtain ⟨n,hn⟩ := mem_iUnion.mp hi
            exact (hk (max n k) (le_max_right _ _)).mp
              (mem_iInter₂.mp hn _ (le_max_left _ _))⟩
      rw [ha]
      exact MeasurableSet.iUnion fun n ↦ MeasurableSet.iInter fun m ↦
        MeasurableSet.iInter fun _ ↦ mt m
    have hz : Tendsto (fun n ↦ (⟨z (t n),mz _ (mt n)⟩ : part I)) atTop
        (𝓝 (⟨z a,mz _ ma⟩ : part I)) := by
      apply tendsto_subtype_rng.mpr
      apply tendsto_pi_nhds.mpr
      intro i
      apply tendsto_nhds_of_eventually_eq
      filter_upwards [ht i] with n hn
      simp [z, hn]
    have hh := hf hz
    rw [nhds_discrete, tendsto_pure] at hh
    filter_upwards [hh] with n hn
    change f ⟨z (t n),mz _ (mt n)⟩ = f ⟨z a,mz _ ma⟩ at hn
    exact ⟨fun ⟨_,h⟩ ↦ ⟨ma,hn ▸ h⟩,fun ⟨_,h⟩ ↦ ⟨mt n,hn.symm ▸ h⟩⟩
  by_contra hxy
  refine no_gap hq hi ⟨∅, univ, MeasurableSet.empty, empty_subset _, ?_, ?_⟩
  · refine ⟨MeasurableSet.univ,?_⟩
    rwa [show (⟨z univ,_⟩ : part I) = y from Subtype.ext (by ext; simp [z])]
  intro b _ _ hb hbad
  obtain ⟨mb,hbad⟩ := hbad
  apply hbad
  apply h
  · intro i his
    simp [z, hy i his]
  · apply hb.subset
    intro i hi
    by_contra hh
    have hb' : i ∉ b := fun h ↦ hh ⟨h, notMem_empty _⟩
    exact hi (by simp [z, hb'])

omit [MeasurableSpace I] [MeasurableSingletonClass I] in
/-- Below measurable size every sequentially continuous binary test is continuous. -/
public theorem continuous_of_belowMeasurable (hi : BelowMeasurable I)
    {f : (I → Bool) → Bool} (hf : SeqContinuous f) : Continuous f := by
  let : MeasurableSpace I := ⊤
  let : MeasurableSingletonClass I := ⟨fun _ ↦ trivial⟩
  have hp : Pinned I := fun _ _ _ _ h ↦ h I hi id fun _ ↦ trivial
  have hc : Continuous (fun y : part I ↦ f y.val) :=
    continuous_on_part hp fun _ _ h ↦ hf (tendsto_subtype_rng.mp h)
  exact hc.comp (continuous_id.subtype_mk (fun _ ↦ trivial))

end SequentialCube

/-- The binary cube used to attach an uncountable family of principal ultrafilters
is small enough for the two-valued sequential continuity theorem. -/
public theorem continuous_of_seqContinuous_cube
    {f : (Set UniformUltrafilterOmegaOne → Bool) → Bool} (hf : SeqContinuous f) :
    Continuous f := by
  apply SequentialCube.continuous_of_belowMeasurable _ hf
  apply BelowMeasurable.powerset
  apply BelowMeasurable.two_continuum
  change #(OmegaOne × ℕ) ≤ _
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    OrdinalCardinalities.omegaOne, Cardinal.mk_nat, Cardinal.mul_eq_left
      Cardinal.aleph0_lt_aleph_one.le Cardinal.aleph0_lt_aleph_one.le Cardinal.aleph0_pos.ne']
  exact Cardinal.aleph_one_le_continuum.trans (Cardinal.cantor _).le

end TopologyByExample
