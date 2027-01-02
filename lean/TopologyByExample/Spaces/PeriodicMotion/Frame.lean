/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactRigid.Coarse
public import TopologyByExample.Spaces.PeriodicMotion.Profile
public import TopologyByExample.Spaces.PeriodicMotion.Wide.WideProfile
import all TopologyByExample.Spaces.PeriodicMotion.Wide.WideProfile
import TopologyByExample.Spaces.ContactRigid.Marked
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Topologies realising a coloured doubly transitive group

A frame is a doubly transitive group of permutations of a set, all of finite order, with a colouring
that realises every finite pattern, a sequence testing for the identity, and an abelian group of
translations acting on a chart. Each frame carries four topologies: Hausdorff or hyperconnected,
and with or without the test sequence converging. In each of them the
homeomorphisms are exactly the permutations of the group. The values that do not depend on
the choice of frame are proved here once.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.ContactRigid

namespace TopologyByExample.PeriodicMotion

/-- A doubly transitive periodic group of permutations with the colouring, the test sequence and the
chart of translations from which its topologies are built. -/
structure Frame where
  /-- The underlying set. -/
  X : Type
  /-- The group of permutations. -/
  G : Type
  [group : Group G]
  [action : MulAction G X]
  [infinite : Infinite X]
  /-- The colouring whose translates generate the coarse topology. -/
  color : X → Color
  /-- The limit of the test sequence. -/
  base : X
  /-- The test sequence. -/
  seq : Set X
  rich : Rich G color univ
  pairs : ∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v
  period : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1
  big : ¬ Countable G
  converge : ∀ U ∈ @nhds X (coarse G color) base, (seq \ U).Finite
  quiet : ∀ g : G, (seq \ {x | (color (g • x)).2 = 0}).Finite
  safe : ∀ y ∈ insert base seq, (color y).2 = 0
  sees : ∀ g : G, g ≠ 1 → ∃ y ∈ seq, (color (g • y)).2 = 2
  /-- The group of translations. -/
  A : Type
  [add : AddCommGroup A]
  [nontrivial : Nontrivial A]
  /-- The chart on which the translations act. -/
  chart : A → X
  /-- The permutation given by a translation. -/
  shift : A → G
  chart_injective : Function.Injective chart
  shift_chart : ∀ v x : A, shift v • chart x = chart (v + x)
  shift_off : ∀ v : A, ∀ x ∉ range chart, shift v • x = x

namespace Frame

attribute [instance] group action infinite add nontrivial

variable (F : Frame)

/-- The test sequence, or the empty set when it is not kept. -/
def kept (m : Bool) : Set F.X := if m then F.seq else ∅

/-- What the four topologies on a frame have in common, and how they differ. -/
structure Realises (b m : Bool) (t : TopologicalSpace F.X) : Prop where
  t1 : T1Space F.X
  separation : if b then T2Space F.X else PreirreducibleSpace F.X
  connected : PreconnectedSpace F.X
  continuous : ∀ g : F.G, Continuous (fun x : F.X ↦ g • x)
  homeo : ∀ e : F.X ≃ₜ F.X, ∃ g : F.G, ∀ x, e x = g • x
  compact : IsCompact (insert F.base (F.kept m))
  test : IsOpen {x | (F.color x).2 ≠ 2}
  finite : m = false → ∀ K : Set F.X, IsCompact K → K.Finite
  noncompact : ¬ CompactSpace F.X
  meet : ∀ U V : Set F.X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
    (closure U ∩ closure V).Nonempty
  bad : ∀ g : F.G, g ≠ 1 → Wide.BadChart {x : F.X | g • x ≠ x}
  not_slh : ¬ StronglyLocallyHomogeneousSpace F.X
  dense : ∀ U : Set F.X, @IsOpen F.X (coarse F.G F.color) U →
    @Dense F.X (coarse F.G F.color) U → IsOpen U ∧ Dense U

/-- A frame has a topology of each of the four kinds. -/
theorem exists_topology (b m : Bool) : ∃ t : TopologicalSpace F.X, F.Realises b m t := by
  have sep := separates F.pairs F.rich
  have conv : ∀ U ∈ @nhds F.X (coarse F.G F.color) F.base, (F.kept m \ U).Finite := by
    cases m
    · simp [kept]
    · exact F.converge
  have quiet : ∀ g : F.G, (F.kept m \ {x | (F.color (g • x)).2 = 0}).Finite := by
    cases m
    · simp [kept]
    · exact F.quiet
  obtain ⟨t, fine, dense, ht, hconn, hc, he, hm, hd, hk, hu, hf⟩ :=
    decorated_dense F.rich sep (of_two F.pairs) F.base (F.kept m) conv quiet
  have hf' : m = false → ∀ K : Set F.X, IsCompact K → K.Finite := by
    rintro rfl
    exact hf rfl
  obtain ⟨p, hp, sh, den, hs, hu'⟩ := motion_filter F.rich sep fine hc hu
  obtain ⟨z⟩ := (inferInstance : Nonempty F.X)
  obtain ⟨V, W, hv, hz, hw, hw', hvw⟩ := sh z
  have choose : ∃ u : TopologicalSpace F.X, t ≤ u ∧ @T1Space F.X u ∧
      (if b then @T2Space F.X u else @PreirreducibleSpace F.X u) ∧
      (∀ g : F.G, @Continuous F.X F.X u u (fun x ↦ g • x)) ∧
      (∀ e : @Homeomorph F.X F.X u u, ∃ g : F.G, ∀ x, e x = g • x) ∧
      @IsOpen F.X u {x | (F.color x).2 ≠ 2} ∧
      (m = false → ∀ K : Set F.X, @IsCompact F.X u K → K.Finite) ∧
      ¬ @CompactSpace F.X u ∧ @IsOpen F.X u W ∧
      (∀ U : Set F.X, @IsOpen F.X t U → @Dense F.X t U → @IsOpen F.X u U) := by
    cases b with
    | true =>
      refine ⟨t, le_rfl, inferInstance, inferInstanceAs (T2Space F.X), hc, he, hu, hf', ?_, hw,
        fun _ h _ ↦ h⟩
      intro h
      exact Wide.not_t25 hd inferInstance
    | false =>
      refine ⟨trim p, fun _ h ↦ ((open_trim p).mp h).1, trim_t1 den, ?_, hs, ?_,
        hu', fun e _ h ↦ trim_finite sh den (hf' e) h, trim_noncompact sh hd,
        (open_trim p).mpr ⟨hw, fun _ ↦ hw'⟩,
        fun U h d ↦ (open_trim p).mpr ⟨h, fun _ ↦ den U h d⟩⟩
      · refine @PreirreducibleSpace.mk F.X (trim p) fun U V hu hv ↦ ?_
        rintro ⟨x, -, hx⟩ ⟨y, -, hy⟩
        obtain ⟨z, hz⟩ := Filter.nonempty_of_mem
          (inter_mem (((open_trim p).mp hu).2 ⟨x, hx⟩) (((open_trim p).mp hv).2 ⟨y, hy⟩))
        exact ⟨z, mem_univ z, hz⟩
      intro e
      obtain ⟨f, h⟩ := lift_trim sh e
      obtain ⟨g, hg⟩ := he f
      exact ⟨g, fun x ↦ (h x).trans (hg x)⟩
  obtain ⟨u, le, one, two, act, all, test, fin, nc, op, keep⟩ := choose
  have compact : @IsCompact F.X u (insert F.base (F.kept m)) := by
    simpa only [image_id] using @IsCompact.image F.X F.X t u _ id hk (continuous_id_of_le le)
  let := t
  refine ⟨u, one, two, @PreconnectedSpace.mk F.X u fun U B hu hb ↦
      @isPreconnected_univ F.X t _ U B (le _ hu) (le _ hb),
    act, all, compact, test, fin, nc,
    fun U V hu hv hU hV ↦ ?_,
    fun g h ↦ Wide.bad_mono (Wide.bad_chart (isOpen_ne_fun (hc g) continuous_id) (hm g h)) le,
    ?_, fun U hu hd ↦ ?_⟩
  · obtain ⟨x, -, hx, hy⟩ := (hd U V (le _ hu) (le _ hv) hU hV).nonempty
    exact ⟨x, closure.mono le hx, closure.mono le hy⟩
  · intro h
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hw'
    obtain ⟨U, hU, hx', hW, htr⟩ := @StronglyLocallyHomogeneousSpace.out F.X u h x W op hx
    obtain ⟨y, hy, hn⟩ :=
      (large_open (le _ hU) ⟨x, hx'⟩).exists_notMem_finite (finite_singleton x)
    obtain ⟨e, hey, hfix⟩ := htr x hx' y hy
    obtain ⟨g, hg⟩ := all e
    have hn' : g ≠ 1 := by
      rintro rfl
      exact hn (hey.symm.trans ((hg x).trans (one_smul _ _)))
    obtain ⟨a, ha, ha'⟩ := (Wide.moved_dense hc hm hn').inter_open_nonempty _ hv ⟨z, hz⟩
    exact ha' ((hg a).symm.trans (hfix a fun h ↦ Set.disjoint_left.mp hvw ha (hW h)))
  · have hd' := dense U hu hd
    refine ⟨keep U (fine _ hu) hd', fun x ↦ ?_⟩
    rw [@mem_closure_iff F.X u]
    exact fun V hV hx ↦ mem_closure_iff.mp (hd' x) V (le _ hV) hx

/-- The chosen topology: Hausdorff if `b` holds and hyperconnected otherwise; the test sequence
converges if `m` holds, and otherwise all compact sets are finite. -/
@[instance_reducible] noncomputable def topology (b m : Bool) : TopologicalSpace F.X :=
  (F.exists_topology b m).choose

/-- The chosen topology has the properties for which it was chosen. -/
theorem realises (b m : Bool) : F.Realises b m (F.topology b m) :=
  (F.exists_topology b m).choose_spec

/-- Only the identity of the group fixes every point. -/
theorem faithful {g h : F.G} (eq : ∀ x : F.X, g • x = h • x) : g = h := by
  classical
  by_contra ne
  obtain ⟨x, _, _, hx⟩ :=
    F.rich {g, h} (fun a ↦ if a = h then (0, 0) else (1, 0)) ∅ finite_empty
  have e := (hx g (by simp)).symm.trans ((congrArg F.color (eq x)).trans (hx h (by simp)))
  simp [ne] at e

section Values

variable {F} {b m : Bool} {t : TopologicalSpace F.X} (r : F.Realises b m t)

include r

/-- Double transitivity of the group is strong 2-homogeneity. -/
theorem Realises.strongly_two : StronglyTwoHomogeneousSpace F.X := by
  refine ⟨fun x y u v hxy huv ↦ ?_⟩
  obtain ⟨g, hx, hy⟩ := F.pairs x y u v hxy huv
  exact ⟨Wide.homeo r.continuous g, hx, hy⟩

/-- Every homeomorphism has finite order. -/
theorem Realises.torsion : TorsionHomeomorphismGroup F.X := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨g, hg⟩ := r.homeo e
  obtain ⟨n, hn, h⟩ := F.period g
  refine ⟨n, hn, ?_⟩
  rw [show (e : F.X → F.X) = (g • ·) from funext hg, smul_iterate, h, one_smul_eq_id]

/-- There are uncountably many homeomorphisms. -/
theorem Realises.not_countable_homeo : ¬ CountableHomeomorphismGroup F.X := by
  intro h
  have := h.out
  have inj : Function.Injective (Wide.homeo r.continuous) := fun g h e ↦
    F.faithful fun x ↦ DFunLike.congr_fun e x
  exact F.big inj.countable

/-- Two points never have neighbourhoods with disjoint closures. -/
theorem Realises.not_t25 : ¬ T25Space F.X := by
  intro h
  obtain ⟨x, y, hn⟩ := exists_pair_ne F.X
  obtain ⟨U, hx, hu, V, hy, hv, hs⟩ := exists_open_nhds_disjoint_closure hn
  obtain ⟨z, hz⟩ := r.meet U V hu hv ⟨x, hx⟩ ⟨y, hy⟩
  exact Set.disjoint_left.mp hs hz.1 hz.2

/-- The topology is not metrizable. -/
theorem Realises.not_metrizable : ¬ TopologicalSpace.MetrizableSpace F.X :=
  fun _ ↦ r.not_t25 inferInstance

/-- The hyperconnected topologies are not Hausdorff. -/
theorem Realises.not_t2 (hb : b = false) : ¬ T2Space F.X := by
  subst hb
  intro h
  have : PreirreducibleSpace F.X := r.separation
  obtain ⟨x, y, hn⟩ := exists_pair_ne F.X
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hn
  obtain ⟨z, hz, hz'⟩ := nonempty_preirreducible_inter hu hv ⟨x, hx⟩ ⟨y, hy⟩
  exact Set.disjoint_left.mp hd hz hz'

/-- No group operation is compatible with the topology. -/
theorem Realises.not_group : ¬ AdmitsTopologicalGroupStructure F.X := by
  intro h
  have := r.t1
  obtain ⟨grp, top⟩ := h.out
  let : UniformSpace F.X := IsTopologicalGroup.rightUniformSpace F.X
  exact r.not_t25 inferInstance

/-- A countable underlying set excludes countable dense homogeneity. -/
theorem Realises.not_cdh_of_countable [Countable F.X] : ¬ CountableDenseHomogeneousSpace F.X := by
  intro h
  have := r.t1
  have := r.connected
  let x := F.base
  have hd : Dense ({x}ᶜ : Set F.X) := dense_compl_singleton_iff_not_open.mpr
    fun ho ↦ large_open ho (singleton_nonempty _) (finite_singleton _)
  obtain ⟨e, he⟩ := h.out univ _ countable_univ dense_univ (to_countable _) hd
  have hx : x ∈ e '' univ := ⟨e.symm x, mem_univ _, e.apply_symm_apply _⟩
  exact (show x ∈ ({x}ᶜ : Set F.X) by rwa [← he]) rfl

/-- If countable sets miss dense open sets of the coarse topology, none of them is dense. -/
theorem Realises.not_dense (nd : ∀ A : Set F.X, A.Countable → ∃ U : Set F.X,
      @IsOpen F.X (coarse F.G F.color) U ∧ @Dense F.X (coarse F.G F.color) U ∧ Disjoint A U)
    {A : Set F.X} (ha : A.Countable) : ¬ Dense A := by
  intro h
  obtain ⟨U, ho, hd, dis⟩ := nd A ha
  obtain ⟨ho', hd'⟩ := r.dense U ho hd
  obtain ⟨x, hx⟩ := hd'.nonempty
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (h x) U ho' hx
  exact Set.disjoint_left.mp dis hy' hy

/-- The compact test set makes the compact-open topology discrete. -/
theorem Realises.compactOpen (hm : m = true) : CompactOpenHomeoGroup F.X := by
  subst hm
  refine discrete_test r.compact r.test ?_ ?_
  · intro y hy
    change (F.color y).2 ≠ 2
    rw [F.safe y hy]
    decide
  intro e he z
  obtain ⟨g, hg⟩ := r.homeo e
  by_cases h : g = 1
  · rw [hg, h, one_smul]
  obtain ⟨y, hy, h2⟩ := F.sees g h
  have hn : (F.color (e y)).2 ≠ 2 := he (.inr hy)
  rw [hg] at hn
  exact (hn h2).elim

/-- A permutation in the group without fixed points excludes the fixed point property. -/
theorem Realises.not_fixedPoint (h : ∃ g : F.G, ∀ x : F.X, g • x ≠ x) :
    ¬ HomeomorphismFixedPointProperty F.X := by
  intro hf
  obtain ⟨g, hg⟩ := h
  obtain ⟨x, hx⟩ := hf.out (Wide.homeo r.continuous g)
  exact hg x hx

/-- If every permutation in the group has a fixed point, then so has every homeomorphism. -/
theorem Realises.fixedPoint (h : ∀ g : F.G, ∃ x : F.X, g • x = x) :
    HomeomorphismFixedPointProperty F.X := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨g, hg⟩ := r.homeo e
  obtain ⟨x, hx⟩ := h g
  exact ⟨x, (hg x).trans hx⟩

/-- If compact sets are finite and the compact-open operations are continuous, then the chart is a
topological group. -/
theorem Realises.chart_regular (fin : ∀ K : Set F.X, IsCompact K → K.Finite)
    (h : CompactOpenHomeoGroup F.X) :
    @T35Space F.A (TopologicalSpace.induced F.chart t) := by
  have := r.t1
  let : TopologicalSpace F.A := TopologicalSpace.induced F.chart t
  have hs : IsEmbedding F.chart := ⟨⟨rfl⟩, F.chart_injective⟩
  have : T1Space F.A := hs.t1Space
  let : TopologicalSpace (F.X ≃ₜ F.X) := compactOpenHomeoTopology _
  let tr (v : F.A) : F.X ≃ₜ F.X := Wide.homeo r.continuous (F.shift v)
  have ht (v x : F.A) : tr v (F.chart x) = F.chart (v + x) := F.shift_chart v x
  have hc' (p : F.X) : Continuous (fun v : F.A ↦ tr v p) := by
    by_cases h : p ∈ range F.chart
    · obtain ⟨x, rfl⟩ := h
      have e : (fun v : F.A ↦ tr v (F.chart x)) = fun v ↦ tr x (F.chart v) := by
        funext v
        rw [ht, ht, add_comm]
      rw [e]
      exact (tr x).continuous.comp hs.continuous
    · have e : (fun v : F.A ↦ tr v p) = fun _ ↦ p := funext fun v ↦ F.shift_off v p h
      rw [e]
      exact continuous_const
  have htr : Continuous tr := by
    refine continuous_induced_rng.mpr (ContinuousMap.continuous_compactOpen.mpr ?_)
    intro S hS U hU
    have he : {t | MapsTo ((tr t).toContinuousMap) S U} =
        ⋂ x ∈ S, {t | tr t x ∈ U} := by
      ext t
      exact ⟨fun ht ↦ mem_iInter₂.mpr fun _ hx ↦ ht hx,
        fun ht _ hx ↦ mem_iInter₂.mp ht _ hx⟩
    change IsOpen {t | MapsTo ((tr t).toContinuousMap) S U}
    rw [he]
    exact (fin S hS).isOpen_biInter fun x _ ↦ hU.preimage (hc' x)
  have eval : Continuous (fun f : C(F.X, F.X) ↦ f (F.chart 0)) := continuous_eval_const _
  have ev : Continuous (fun f : F.X ≃ₜ F.X ↦ f (F.chart 0)) :=
    eval.comp
      (show Continuous (fun f : F.X ≃ₜ F.X ↦ f.toContinuousMap) from continuous_induced_dom)
  have add : Continuous (fun p : F.A × F.A ↦ p.1 + p.2) := by
    apply hs.continuous_iff.mpr
    have c := ev.comp (h.continuous_comp.comp
      ((htr.comp continuous_snd).prodMk (htr.comp continuous_fst)))
    change Continuous (fun p : F.A × F.A ↦ tr p.1 (tr p.2 (F.chart 0))) at c
    simpa only [ht, add_zero, Function.comp_def] using c
  have neg : Continuous (fun x : F.A ↦ -x) := by
    apply hs.continuous_iff.mpr
    have c := ev.comp (h.continuous_symm.comp htr)
    have e (v : F.A) : (tr v).symm (F.chart 0) = F.chart (-v) := by
      rw [Homeomorph.symm_apply_eq, ht, add_neg_cancel]
    change Continuous (fun x : F.A ↦ (tr x).symm (F.chart 0)) at c
    simpa only [e, Function.comp_def] using c
  have : ContinuousAdd F.A := ⟨add⟩
  have : ContinuousNeg F.A := ⟨neg⟩
  have : IsTopologicalAddGroup F.A := ⟨⟩
  let : UniformSpace F.A := IsTopologicalAddGroup.rightUniformSpace F.A
  exact @T35Space.mk _ _ inferInstance UniformSpace.toCompletelyRegularSpace

/-- In these topologies finite compact sets exclude continuous compact-open operations. -/
theorem Realises.not_compactOpen (fin : ∀ K : Set F.X, IsCompact K → K.Finite) :
    ¬ CompactOpenHomeoGroup F.X := by
  intro h
  have reg := r.chart_regular fin h
  obtain ⟨v, hv⟩ := exists_ne (0 : F.A)
  have he : range F.chart = {x : F.X | F.shift v • x ≠ x} := by
    ext p
    refine ⟨?_, fun hp ↦ by_contra fun h ↦ hp (F.shift_off v p h)⟩
    rintro ⟨x, rfl⟩ h
    exact hv (add_right_cancel
      ((F.chart_injective ((F.shift_chart v x).symm.trans h)).trans (zero_add x).symm))
  have hg : F.shift v ≠ 1 := by
    intro hg
    have h : F.chart 0 ∈ {x : F.X | F.shift v • x ≠ x} := he ▸ mem_range_self (0 : F.A)
    rw [hg] at h
    exact h (one_smul _ _)
  exact r.bad _ hg F.A F.chart F.chart_injective he inferInstance

end Values

end Frame

end TopologyByExample.PeriodicMotion
