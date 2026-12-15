/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.MetricSpace.Perfect
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.CantorSetPerfect
public import TopologyByExample.Theorems.CantorAvoidance
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable

/-!
# A refinement by disjoint columns and small deletions

The columns meet every old nonempty open even after a small deletion. A dense set
outside the columns forces maps to regular spaces to respect the old topology.

This file was written by Codex (OpenAI GPT-6) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.ColumnRefinement

open TopologicalSpace

/-- Cantor space labels the columns as well as the points of each column at one level. -/
abbrev C := ℕ → Bool

/-- Data placing the disjoint levels and one reserved Cantor copy. -/
structure Frame (X : Type) [TopologicalSpace X] where
  /-- A countable dense set outside the columns. -/
  R : Set X
  /-- Countability of the reserved dense set. -/
  countable : R.Countable
  /-- Density in the old topology. -/
  dense : Dense R
  /-- A reserved Cantor copy. -/
  d : C ↪ X
  /-- Continuity on the reserved copy. -/
  cont : Continuous d
  /-- All levels with their labels. -/
  e : (ℕ × C × C) ↪ X
  /-- The levels avoid the dense set. -/
  avoid : ∀ z, e z ∉ R
  /-- The levels avoid the reserved copy. -/
  miss : ∀ z, e z ∉ range d
  /-- Every nonempty open contains whole levels arbitrarily far out. -/
  late : ∀ U : Set X, IsOpen U → U.Nonempty → ∀ N : ℕ, ∃ j ≥ N, ∀ b t, e (j, b, t) ∈ U

private theorem cantor_large {s : Set C} (h : s.Countable) : ∃ t, t ∉ s := by
  have he : #C = 𝔠 := by simp [C]
  by_contra! hs
  have : Countable C := countable_univ_iff.mp (h.mono fun t _ ↦ hs t)
  have hle := Cardinal.mk_le_aleph0 (α := C)
  rw [he] at hle
  exact aleph0_lt_continuum.not_ge hle

namespace Frame

variable {X : Type} [τ : TopologicalSpace X] (p : Frame X)

/-- A column contains all points of one label at every level. -/
def column (b : C) : Set X := {x | ∃ j t, p.e (j, b, t) = x}

/-- Deletions have countable traces on the reserved copy and on each column
at every sufficiently late level. -/
def Small (s : Set X) : Prop :=
  (p.d ⁻¹' s).Countable ∧
    ∃ N, ∀ j ≥ N, ∀ b, {t | p.e (j, b, t) ∈ s}.Countable

theorem small_of_countable {s : Set X} (h : s.Countable) : p.Small s := by
  refine ⟨h.preimage p.d.injective, 0, fun j _ b ↦ ?_⟩
  apply h.preimage (f := fun t ↦ p.e (j, b, t))
  intro u v huv
  exact (Prod.mk.inj (Prod.mk.inj (p.e.injective huv)).2).2

variable {p}

theorem Small.mono {s t : Set X} (h : p.Small s) (ht : t ⊆ s) : p.Small t := by
  obtain ⟨hd, N, hN⟩ := h
  exact ⟨hd.mono (preimage_mono ht), N, fun j hj b ↦ (hN j hj b).mono fun _ h ↦ ht h⟩

theorem Small.union {s t : Set X} (h : p.Small s) (g : p.Small t) : p.Small (s ∪ t) := by
  obtain ⟨hd, N, hN⟩ := h
  obtain ⟨gd, M, gM⟩ := g
  exact ⟨hd.union gd, max N M, fun j hj b ↦
    (hN j (le_of_max_le_left hj) b).union (gM j (le_of_max_le_right hj) b)⟩

variable (p)

theorem column_unique {x : X} {a b : C} (ha : x ∈ p.column a) (hb : x ∈ p.column b) :
    a = b := by
  obtain ⟨i, u, hu⟩ := ha
  obtain ⟨j, v, hv⟩ := hb
  exact (Prod.mk.inj (Prod.mk.inj (p.e.injective (hu.trans hv.symm))).2).1

/-- A basic neighborhood at a column point may be restricted to its column. -/
@[instance_reducible]
def topology : TopologicalSpace X where
  IsOpen V := ∀ x ∈ V, ∃ U E, IsOpen[τ] U ∧ x ∈ U ∧ p.Small E ∧ x ∉ E ∧
    ∀ y ∈ U, y ∉ E → (∀ b, x ∈ p.column b → y ∈ p.column b) → y ∈ V
  isOpen_univ x _ :=
    ⟨univ, ∅, isOpen_univ, mem_univ x, p.small_of_countable countable_empty,
      notMem_empty x, fun y _ _ _ ↦ mem_univ y⟩
  isOpen_inter S T hS hT x hx := by
    obtain ⟨U, E, hU, hxU, hE, hxE, h⟩ := hS x hx.1
    obtain ⟨V, F, hV, hxV, hF, hxF, g⟩ := hT x hx.2
    exact ⟨U ∩ V, E ∪ F, hU.inter hV, ⟨hxU, hxV⟩, hE.union hF, not_or.mpr ⟨hxE, hxF⟩,
      fun y hy hne hyb ↦ ⟨h y hy.1 (fun e ↦ hne (.inl e)) hyb,
        g y hy.2 (fun e ↦ hne (.inr e)) hyb⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨U, E, hU, hxU, hE, hxE, h⟩ := hS s hs x hxs
    exact ⟨U, E, hU, hxU, hE, hxE, fun y hy hne hyb ↦ ⟨s, hs, h y hy hne hyb⟩⟩

theorem finer : p.topology ≤ τ :=
  fun _ h x hx ↦ ⟨_, ∅, h, hx, p.small_of_countable countable_empty,
    notMem_empty x, fun _ hy _ _ ↦ hy⟩

theorem isOpen_column (b : C) : IsOpen[p.topology] (p.column b) :=
  fun x hx ↦ ⟨univ, ∅, isOpen_univ, mem_univ x, p.small_of_countable countable_empty,
    notMem_empty x, fun _ _ _ h ↦ h b hx⟩

theorem isClosed_small {s : Set X} (h : p.Small s) : IsClosed[p.topology] s :=
  @IsClosed.mk X p.topology s fun x hx ↦
    ⟨univ, s, isOpen_univ, mem_univ x, h, hx, fun _ _ hy _ ↦ hy⟩

theorem isDiscrete_small {s : Set X} (h : p.Small s) : @IsDiscrete X p.topology s := by
  exact (@isDiscrete_iff_forall_mem_exists_isClosed X p.topology s).mpr fun t ht ↦
    ⟨t, p.isClosed_small (h.mono ht), inter_eq_self_of_subset_left ht⟩

theorem anticompact : @AnticompactSpace X p.topology := by
  refine @AnticompactSpace.mk X p.topology ?_
  intro K hK
  by_contra h
  obtain ⟨s, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite h
  have hsmall := p.small_of_countable hc
  exact hi (@IsCompact.finite X p.topology s
    (@IsCompact.of_isClosed_subset X p.topology K s hK (p.isClosed_small hsmall) hs)
    (p.isDiscrete_small hsmall))

theorem exists_column_point {U E : Set X} (hU : IsOpen U) (hne : U.Nonempty)
    (hE : p.Small E) (b : C) : ∃ y ∈ U, y ∉ E ∧ y ∈ p.column b := by
  obtain ⟨-, N, hN⟩ := hE
  obtain ⟨j, hj, he⟩ := p.late U hU hne N
  obtain ⟨t, ht⟩ := cantor_large (hN j hj b)
  exact ⟨_, he b t, ht, j, t, rfl⟩

/-- Every basic neighborhood meets any old open meeting its old part, even
after an additional small deletion from that open. -/
theorem spread {V : Set X} (hV : IsOpen[p.topology] V) {x : X} (hx : x ∈ V) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ W E, IsOpen W → (U ∩ W).Nonempty → p.Small E →
      ∃ y ∈ V, y ∈ W ∧ y ∉ E := by
  classical
  obtain ⟨U, F, hU, hxU, hF, -, h⟩ := hV x hx
  refine ⟨U, hU, hxU, fun W E hW hne hE ↦ ?_⟩
  obtain ⟨b, hb⟩ : ∃ b, ∀ c, x ∈ p.column c → b = c := by
    by_cases he : ∃ b, x ∈ p.column b
    · obtain ⟨b, hb⟩ := he
      exact ⟨b, fun _ hc ↦ p.column_unique hb hc⟩
    exact ⟨fun _ ↦ false, fun c hc ↦ (he ⟨c, hc⟩).elim⟩
  obtain ⟨y, hy, hyE, hyb⟩ := p.exists_column_point (hU.inter hW) hne (hF.union hE) b
  exact ⟨y, h y hy.1 (fun hf ↦ hyE (.inl hf)) (fun c hc ↦ hb c hc ▸ hyb),
    hy.2, fun he ↦ hyE (.inr he)⟩

theorem uncolumned {V : Set X} (hV : IsOpen[p.topology] V) {x : X}
    (hx : x ∈ V) (hr : x ∉ range p.e) :
    ∃ U E, IsOpen U ∧ x ∈ U ∧ p.Small E ∧ U \ E ⊆ V := by
  obtain ⟨U, E, hU, hxU, hE, -, h⟩ := hV x hx
  refine ⟨U, E, hU, hxU, hE, fun y hy ↦ h y hy.1 hy.2 ?_⟩
  rintro b ⟨j, t, ht⟩
  exact (hr ⟨_, ht⟩).elim

/-- Around each point of a refined open, the closure contains the dense set
inside an old neighborhood of the point. -/
theorem dense_trace {V : Set X} (hV : IsOpen[p.topology] V) {x : X} (hx : x ∈ V) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ U ∩ p.R ⊆ closure[p.topology] V := by
  obtain ⟨U, hU, hxU, h⟩ := p.spread hV hx
  refine ⟨U, hU, hxU, fun r hr ↦ (@mem_closure_iff X p.topology r V).mpr ?_⟩
  intro W hW hrW
  have hne : r ∉ range p.e := by
    rintro ⟨z, rfl⟩
    exact p.avoid z hr.2
  obtain ⟨A, E, hA, hrA, hE, hsub⟩ := p.uncolumned hW hrW hne
  obtain ⟨y, hy, hyA, hyE⟩ := h A E hA ⟨r, hr.1, hrA⟩ hE
  exact ⟨y, hsub ⟨hyA, hyE⟩, hy⟩

private theorem map_dense_trace {Z : Type*} [TopologicalSpace Z] {f : X → Z}
    (hf : Continuous[p.topology, _] f) {x : X} {V : Set Z} (hV : V ∈ 𝓝 (f x))
    (hcl : IsClosed V) : ∃ U, IsOpen U ∧ x ∈ U ∧ U ∩ p.R ⊆ f ⁻¹' V := by
  have ho : IsOpen[p.topology] (f ⁻¹' interior V) :=
    @IsOpen.preimage X Z p.topology _ f hf _ isOpen_interior
  obtain ⟨U, hU, hx, ht⟩ := p.dense_trace ho (show x ∈ _ from mem_interior_iff_mem_nhds.mpr hV)
  have hc : IsClosed[p.topology] (f ⁻¹' V) := @IsClosed.preimage X Z p.topology _ f hf _ hcl
  exact ⟨U, hU, hx, ht.trans (@closure_minimal X p.topology _ _
    (preimage_mono interior_subset) hc)⟩

/-- The refinement leaves unchanged all continuous maps to regular spaces. -/
theorem continuous_old {Z : Type*} [TopologicalSpace Z] [RegularSpace Z] {f : X → Z}
    (hf : Continuous[p.topology, _] f) : Continuous f := by
  refine continuous_def.mpr fun O hO ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨V, hV, hc, hVO⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds (show f x ∈ O from hx))
  obtain ⟨U, hU, hxU, ht⟩ := p.map_dense_trace hf hV hc
  refine ⟨U, fun y hy ↦ hVO ?_, hU, hxU⟩
  by_contra h
  obtain ⟨W, hW, hw, hWV⟩ := exists_mem_nhds_isClosed_subset
    (hc.isOpen_compl.mem_nhds (show f y ∈ Vᶜ from h))
  obtain ⟨A, hA, hyA, ha⟩ := p.map_dense_trace hf hW hw
  obtain ⟨r, ⟨hrU, hrA⟩, hr⟩ := p.dense.inter_open_nonempty _ (hU.inter hA) ⟨y, hy, hyA⟩
  exact hWV (ha ⟨hrA, hr⟩) (ht ⟨hrU, hr⟩)

theorem continuous_self [RegularSpace X] {f : X → X}
    (hf : Continuous[p.topology, p.topology] f) : Continuous f :=
  p.continuous_old (@Continuous.comp X X X p.topology p.topology τ f id
    (@continuous_id_of_le X p.topology τ p.finer) hf)

theorem fixedPointProperty [RegularSpace X] [FixedPointProperty X] :
    @FixedPointProperty X p.topology :=
  @FixedPointProperty.mk X p.topology fun f hf ↦
    FixedPointProperty.out f (p.continuous_self hf)

theorem rigidSpace [RegularSpace X] [RigidSpace X] : @RigidSpace X p.topology := by
  refine @RigidSpace.mk X p.topology fun h ↦ ?_
  have hc := @Frame.continuous_self X τ p _
  have hr := @RigidSpace.out X τ inferInstance
  let := p.topology
  let g : @Homeomorph X X τ τ := @Homeomorph.mk X X τ τ h.toEquiv
    (hc h.continuous) (hc h.symm.continuous)
  apply Homeomorph.toEquiv_injective
  exact congrArg (@Homeomorph.toEquiv X X τ τ) (hr g)

theorem pseudocompactSpace [CompactSpace X] : @PseudocompactSpace X p.topology := by
  refine @PseudocompactSpace.mk X p.topology fun f ↦ ?_
  have h := isCompact_range (p.continuous_old (@ContinuousMap.continuous X ℝ p.topology _ f))
  exact ⟨h.bddAbove, h.bddBelow⟩

theorem submetrizableSpace [MetrizableSpace X] : @SubmetrizableSpace X p.topology :=
  @SubmetrizableSpace.of_le X p.topology τ p.finer inferInstance

section Existence

variable [IsCompletelyMetrizableSpace X] [PerfectSpace X]

private theorem copy {R U : Set X} (hR : R.Countable) (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ d : C ↪ X, Continuous d ∧ range d ⊆ U ∧ Disjoint (range d) R := by
  let := upgradeIsCompletelyMetrizable X
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hV, hxV, hVU⟩ := (isCompact_singleton (x := x)).exists_isOpen_closure_subset
    (by rw [nhdsSet_singleton]; exact hU.mem_nhds hx)
  obtain ⟨f, hfV, hfc, hfi⟩ := hV.perfect_closure.exists_nat_bool_injection
    (Set.Nonempty.closure ⟨x, hxV (mem_singleton x)⟩)
  obtain ⟨g, hgc, hgi, hgf, hgR⟩ :=
    ScaleSets.exists_cantor_copy_avoiding_countable f hfc hfi hR
  exact ⟨⟨g, hgi⟩, hgc, hgf.trans (hfV.trans hVU), hgR⟩

/-- Place a frame around any specified countable dense set. Each new copy
avoids the closed union of the reserved copy and all earlier levels. -/
theorem exists_frame [Nonempty X] [SecondCountableTopology X] {R : Set X}
    (hR : R.Countable) (hd : Dense R) : ∃ p : Frame X, p.R = R := by
  classical
  obtain ⟨d, hdc, -, hdR⟩ := copy hR isOpen_univ univ_nonempty
  obtain ⟨B, hb⟩ := exists_seq_basis X
  let U (j : ℕ) := if (B j).Nonempty then B j else univ
  have hu (j : ℕ) : IsOpen (U j) ∧ (U j).Nonempty := by
    unfold U
    split
    · exact ⟨hb.isOpen (mem_range_self _), by assumption⟩
    · exact ⟨isOpen_univ, univ_nonempty⟩
  let State := {s : Set X // IsClosed s ∧ Disjoint s R}
  have step (j : ℕ) (s : State) :
      ∃ f : C ↪ X, Continuous f ∧ range f ⊆ U j \ s.val ∧ Disjoint (range f) R := by
    obtain ⟨x, hx, hr⟩ := hd.inter_open_nonempty _ (hu j).1 (hu j).2
    exact copy hR ((hu j).1.sdiff s.property.1)
      ⟨x, hx, fun hs ↦ disjoint_left.mp s.property.2 hs hr⟩
  choose f hfc hfu hfr using step
  let S : ℕ → State := Nat.rec ⟨range d, (isCompact_range hdc).isClosed, hdR⟩
    (fun j s ↦ ⟨s.val ∪ range (f j s), s.property.1.union (isCompact_range (hfc j s)).isClosed,
      disjoint_union_left.mpr ⟨s.property.2, hfr j s⟩⟩)
  have hmono : Monotone (fun j ↦ (S j).val) :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have heq : #(C × C) = #C := by simp [C, mk_prod, continuum_mul_self]
  let code := (Cardinal.eq.mp heq).some
  let e (j : ℕ) (z : C × C) := f j (S j) (code z)
  have hmem (j : ℕ) (z : C × C) : e j z ∈ U j \ (S j).val :=
    hfu j (S j) (mem_range_self _)
  have hprev {i j : ℕ} (h : i < j) (z : C × C) : e i z ∈ (S j).val :=
    hmono (show i + 1 ≤ j from h) (Or.inr (mem_range_self _))
  have hinj : Function.Injective (fun z : ℕ × C × C ↦ e z.1 z.2) := by
    rintro ⟨i, x⟩ ⟨j, y⟩ (h : e i x = e j y)
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact ((hmem j y).2 (h ▸ hprev hij x)).elim
    · exact congrArg (Prod.mk i) (code.injective ((f i (S i)).injective h))
    · exact ((hmem i x).2 (h.symm ▸ hprev hji y)).elim
  refine ⟨⟨R, hR, hd, d, hdc, ⟨_, hinj⟩, ?_, ?_, ?_⟩, rfl⟩
  · exact fun z ↦ disjoint_left.mp (hfr z.1 (S z.1)) (mem_range_self _)
  · exact fun z h ↦ (hmem z.1 z.2).2 (hmono (Nat.zero_le z.1) h)
  intro V hV hne N
  obtain ⟨x, hx, hr⟩ := hd.inter_open_nonempty V hV hne
  have hx' : x ∈ V \ (S N).val :=
    ⟨hx, fun hs ↦ disjoint_left.mp (S N).property.2 hs hr⟩
  obtain ⟨_, ⟨j, rfl⟩, hxB, hB⟩ :=
    hb.exists_subset_of_mem_open hx' (hV.sdiff (S N).property.1)
  have hsub (z : C × C) : e j z ∈ V \ (S N).val := by
    apply hB
    simpa only [U, ite_eq_left (show (B j).Nonempty from ⟨x, hxB⟩)] using (hmem j z).1
  refine ⟨j, le_of_not_gt (fun h ↦ ?_), fun b t ↦ (hsub (b, t)).1⟩
  exact (hsub default).2 (hprev h default)

end Existence

/-- The rigid dendrite admits a frame missing a countable dispersion set. -/
theorem rigidDendrite_frame :
    ∃ p : Frame RigidDendrite, IsTotallyDisconnected p.Rᶜ := by
  have := RigidDendrite.compactSpace
  have := RigidDendrite.metrizableSpace
  let := metrizableSpaceMetric RigidDendrite
  have := RigidDendrite.nontrivial
  have := RigidDendrite.connectedSpace
  have := RigidDendrite.secondCountableTopology
  obtain ⟨D, hD, ht⟩ := RigidDendrite.hasCountableDispersionSet.exists_set
  obtain ⟨R, hR, hd⟩ := exists_countable_dense RigidDendrite
  obtain ⟨p, hp⟩ := exists_frame (hR.union hD) (hd.mono subset_union_left)
  refine ⟨p, ?_⟩
  rw [hp]
  exact fun s hs ↦ ht s (hs.trans (compl_subset_compl.mpr subset_union_right))

/-- Cantor space admits a frame. -/
theorem cantor_frame : Nonempty (Frame C) := by
  obtain ⟨R, hR, hd⟩ := exists_countable_dense C
  obtain ⟨p, -⟩ := exists_frame hR hd
  exact ⟨p⟩

theorem cardinal_eq_continuum [SecondCountableTopology X] [T0Space X] (q : Frame X) :
    #X = 𝔠 := by
  refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
  simpa [C] using Cardinal.mk_le_of_injective q.d.injective

theorem not_countablyTight : ¬@CountablyTightSpace X p.topology := by
  intro ht
  let x := p.d default
  have hx : x ∈ closure[p.topology] ({x}ᶜ) := by
    refine (@mem_closure_iff X p.topology x _).mpr fun V hV hxV ↦ ?_
    obtain ⟨U, hU, hxU, h⟩ := p.spread hV hxV
    obtain ⟨y, hy, -, hne⟩ :=
      h U {x} hU ⟨x, hxU, hxU⟩ (p.small_of_countable (countable_singleton x))
    exact ⟨y, hy, hne⟩
  obtain ⟨s, hs, hc, hx'⟩ := @CountablyTightSpace.out X p.topology ht _ x hx
  have he := @IsClosed.closure_eq X p.topology s (p.isClosed_small (p.small_of_countable hc))
  exact hs (he ▸ hx' : x ∈ s) rfl

/-- Every old neighborhood obtained from an uncolumned point lies in the
refined closure of the original open set. -/
theorem closure_at {V : Set X} (hV : IsOpen[p.topology] V) {x : X} (hx : x ∈ V)
    (hr : x ∉ range p.e) : ∃ U, IsOpen U ∧ x ∈ U ∧ U ⊆ closure[p.topology] V := by
  obtain ⟨U, E, hU, hxU, hE, hsub⟩ := p.uncolumned hV hx hr
  refine ⟨U, hU, hxU, fun y hy ↦ (@mem_closure_iff X p.topology y V).mpr ?_⟩
  intro W hW hyW
  obtain ⟨A, -, hyA, h⟩ := p.spread hW hyW
  obtain ⟨z, hz, hzU, hzE⟩ := h U E hU ⟨y, hyA, hy⟩ hE
  exact ⟨z, hz, hsub ⟨hzU, hzE⟩⟩

theorem not_semiregular [PerfectSpace X] [T1Space X] :
    ¬@SemiregularSpace X p.topology := by
  intro hs
  let x := p.d default
  have hn : x ∉ range p.e := by
    rintro ⟨z, hz⟩
    exact p.miss z ⟨default, hz.symm⟩
  let E := p.R \ {x}
  have hE := p.isClosed_small (p.small_of_countable (p.countable.mono
    (show E ⊆ p.R from sdiff_subset)))
  have hb := @SemiregularSpace.isTopologicalBasis X p.topology hs
  obtain ⟨V, hv, hx, hsub⟩ :=
    @IsTopologicalBasis.exists_subset_of_mem_open X p.topology _ hb x Eᶜ
      (fun h ↦ h.2 rfl) (@IsClosed.isOpen_compl X p.topology _ hE)
  have hV := @IsTopologicalBasis.isOpen X p.topology V _ hb hv
  obtain ⟨U, hU, hxU, hUV⟩ := p.closure_at hV hx hn
  have hUV' : U ⊆ V := by
    change @interior X p.topology (closure[p.topology] V) = V at hv
    exact (@interior_maximal X p.topology _ U hUV (p.finer _ hU)).trans hv.subset
  obtain ⟨y, hy, hne⟩ := preperfect_iff_nhds.mp hU.preperfect x hxU U (hU.mem_nhds hxU)
  obtain ⟨r, ⟨hr, hrx⟩, hrR⟩ := p.dense.inter_open_nonempty _ (hU.sdiff isClosed_singleton)
    ⟨y, hy.1, hne⟩
  exact hsub (hUV' hr) ⟨hrR, hrx⟩

theorem not_ccc :
    ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen[p.topology] s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  have hmem (b : C) : p.e (0, b, default) ∈ p.column b := ⟨_, _, rfl⟩
  have hc : (range p.column).Countable := by
    apply h
    · rintro _ ⟨b, rfl⟩
      exact ⟨p.isOpen_column b, _, hmem b⟩
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    exact disjoint_left.mpr fun _ ha hb ↦ hab (congrArg p.column (p.column_unique ha hb))
  have hi : Function.Injective p.column := fun a b hab ↦
    p.column_unique (hmem a) (hab ▸ hmem a : p.e (0, a, default) ∈ p.column b)
  obtain ⟨b, hb⟩ := cantor_large (hc.preimage hi)
  exact hb (mem_range_self b)

private theorem small_diagonal {ι : Type} (label : ι ↪ C) (f : ι → X)
    (hf : ∀ i, f i ∈ p.column (label i)) : p.Small (range f) := by
  refine ⟨countable_empty.mono ?_, 0, fun j _ b ↦ Set.Subsingleton.countable ?_⟩
  · rintro t ⟨i, hi⟩
    obtain ⟨j, u, hu⟩ := hf i
    exact (p.miss _ ⟨t, (hu.trans hi).symm⟩).elim
  rintro t ⟨i, hi⟩ u ⟨k, hk⟩
  have eq {l : ι} {v : C} (h : f l = p.e (j, b, v)) : label l = b :=
    p.column_unique (hf l) ⟨j, v, h.symm⟩
  obtain rfl := label.injective ((eq hi).trans (eq hk).symm)
  exact (Prod.mk.inj (Prod.mk.inj (p.e.injective (hi.symm.trans hk))).2).2

/-- A basis indexed by at most continuum many labels can be punctured once
per label, defeating the neighborhood basis at a point outside all columns. -/
theorem not_weightAtMostContinuum : ¬@WeightAtMostContinuum X p.topology := by
  classical
  intro h
  obtain ⟨B, hB, hcard⟩ := @WeightAtMostContinuum.out X p.topology h
  let x := p.d default
  have hx : x ∉ range p.e := by
    rintro ⟨z, hz⟩
    exact p.miss z ⟨default, hz.symm⟩
  let I := {s : B // x ∈ s.val}
  have hi : #I ≤ #C := by
    refine (mk_le_of_injective (Subtype.val_injective (p := fun s : B ↦ x ∈ s.val))).trans ?_
    simpa [C] using hcard
  let label := (show Nonempty (I ↪ C) from hi).some
  have pick (i : I) : ∃ y ∈ i.val.val, y ∈ p.column (label i) := by
    have ho := @IsTopologicalBasis.isOpen X p.topology _ _ hB i.val.property
    obtain ⟨U, E, hU, hxU, hE, hsub⟩ := p.uncolumned ho i.property hx
    obtain ⟨y, hy, hyE, hyb⟩ := p.exists_column_point hU ⟨x, hxU⟩ hE (label i)
    exact ⟨y, hsub ⟨hy, hyE⟩, hyb⟩
  choose f hf hg using pick
  have hc := p.isClosed_small (p.small_diagonal label f hg)
  have hx' : x ∈ (range f)ᶜ := by
    rintro ⟨i, hi'⟩
    obtain ⟨j, u, hu⟩ := hg i
    exact hx ⟨_, hu.trans hi'⟩
  obtain ⟨s, hs, hxs, hsub⟩ := @IsTopologicalBasis.exists_subset_of_mem_open X p.topology _ hB
    x _ hx' (@IsClosed.isOpen_compl X p.topology _ hc)
  let i : I := ⟨⟨s, hs⟩, hxs⟩
  exact hsub (hf i) (mem_range_self i)

/-- The points at a specified level, indexed by column and position within it. -/
def level (n : ℕ) : Set X := range (fun z : C × C ↦ p.e (n, z))

theorem small_level (n : ℕ) : p.Small (p.level n) := by
  refine ⟨countable_empty.mono ?_, n + 1, fun j hj b ↦ countable_empty.mono ?_⟩
  · rintro t ⟨z, hz⟩
    exact (p.miss _ ⟨t, hz.symm⟩).elim
  · rintro t ⟨z, hz⟩
    exact ((Nat.ne_of_lt hj) (Prod.mk.inj (p.e.injective hz)).1).elim

theorem not_lindelof : ¬@LindelofSpace X p.topology := by
  intro h
  have hc := p.isClosed_small (p.small_level 0)
  have hd := p.isDiscrete_small (p.small_level 0)
  have hl := @IsClosed.isLindelof X p.topology _ h hc
  have he := @IsLindelof.countable_of_isDiscrete X p.topology _ hl hd
  have hi : Function.Injective (fun t : C ↦ p.e (0, default, t)) :=
    fun _ _ ht ↦ (Prod.mk.inj (Prod.mk.inj (p.e.injective ht)).2).2
  obtain ⟨t, ht⟩ := cantor_large (he.preimage hi)
  exact ht ⟨(default, t), rfl⟩

theorem nowhereDense_small {s : Set X} (hs : p.Small s) : @IsNowhereDense X p.topology s := by
  apply (@IsClosed.isNowhereDense_iff X p.topology s (p.isClosed_small hs)).mpr
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  obtain ⟨U, hU, hxU, h⟩ := p.spread (@isOpen_interior X p.topology s) hx
  obtain ⟨y, hy, -, hne⟩ := h U s hU ⟨x, hxU, hxU⟩ hs
  exact hne (@interior_subset X p.topology s y hy)

theorem nowhereDense_copy [T2Space X] : @IsNowhereDense X p.topology (range p.d) := by
  have hclosed : IsClosed[p.topology] (range p.d) :=
    @IsClosed.mk X p.topology _ (p.finer _ (isCompact_range p.cont).isClosed.isOpen_compl)
  apply (@IsClosed.isNowhereDense_iff X p.topology _ hclosed).mpr
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  have hn : x ∉ range p.e := by
    rintro ⟨z, rfl⟩
    exact p.miss z (@interior_subset X p.topology _ _ hx)
  obtain ⟨U, E, hU, hxU, hE, hsub⟩ :=
    p.uncolumned (@isOpen_interior X p.topology _) hx hn
  obtain ⟨y, hy, hyE, j, t, rfl⟩ := p.exists_column_point hU ⟨x, hxU⟩ hE default
  exact p.miss _ (@interior_subset X p.topology _ _ (hsub ⟨hy, hyE⟩))

/-- The reserved copy, the levels and their complement form a countable cover
by nowhere dense sets. -/
theorem meagre [T2Space X] : @IsMeagre X p.topology univ := by
  let S := (range p.d ∪ ⋃ n, p.level n)ᶜ
  have hs : p.Small S := by
    refine ⟨countable_empty.mono ?_, 0, fun j _ b ↦ countable_empty.mono ?_⟩
    · exact fun t ht ↦ (ht (.inl (mem_range_self t))).elim
    exact fun t ht ↦ (ht (.inr (mem_iUnion.mpr ⟨j, (b, t), rfl⟩))).elim
  have hd := p.nowhereDense_copy
  have he := fun n ↦ p.nowhereDense_small (p.small_level n)
  have hr := p.nowhereDense_small hs
  let := p.topology
  have h := (hd.isMeagre.union (isMeagre_iUnion fun n ↦ (he n).isMeagre)).union hr.isMeagre
  exact h.mono (fun x _ ↦ Classical.em (x ∈ _))

private theorem baire_pick (G : ℕ → Set C) (ho : ∀ n, IsOpen (G n))
    (hd : ∀ n, Dense (G n)) {E : Set C} (hE : E.Countable) :
    ∃ z ∉ E, ∀ n, z ∈ G n := by
  have : Countable E := hE
  let W : ℕ ⊕ E → Set C := Sum.elim G fun t ↦ {t.val}ᶜ
  have how : ∀ i, IsOpen (W i) := by
    rintro (n | e)
    · exact ho n
    exact isOpen_compl_singleton
  have hdw : ∀ i, Dense (W i) := by
    rintro (n | e)
    · exact hd n
    exact dense_compl_singleton e.val
  obtain ⟨z, hz⟩ := (dense_iInter_of_isOpen how hdw).nonempty
  exact ⟨z, fun he ↦ mem_iInter.mp hz (.inr ⟨z, he⟩) rfl, fun n ↦ mem_iInter.mp hz (.inl n)⟩

private theorem cover_trace {V : Set X} (hV : IsOpen[p.topology] V) {x : C}
    (hx : p.d x ∈ V) :
    ∃ W A : Set C, IsOpen W ∧ x ∈ W ∧ A.Countable ∧ W \ A ⊆ p.d ⁻¹' V := by
  have hn : p.d x ∉ range p.e := by
    rintro ⟨z, hz⟩
    exact p.miss z ⟨x, hz.symm⟩
  obtain ⟨U, E, hU, hxU, hE, hsub⟩ := p.uncolumned hV hx hn
  exact ⟨p.d ⁻¹' U, p.d ⁻¹' E, hU.preimage p.cont, hxU, hE.1, fun _ h ↦ hsub h⟩

/-- Delete tails of a countable dense set on the reserved Cantor copy. In
any open refinement, Baire category forces one point into members refining
arbitrarily late stages of the cover. -/
theorem not_countablyMetacompact : ¬@CountablyMetacompactSpace X p.topology := by
  classical
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense C
  have : Countable D := hc
  obtain ⟨code, hi⟩ := Countable.exists_injective_nat D
  let U (n : ℕ) : Set X := {x | ∀ i : D, p.d i.val = x → code i ≤ n}
  have ho (n : ℕ) : IsOpen[p.topology] (U n) := by
    have hs : (U n)ᶜ ⊆ p.d '' D := by
      intro x hx
      by_contra hn
      exact hx fun i he ↦ (hn ⟨i.val, i.property, he⟩).elim
    have hcl := p.isClosed_small (p.small_of_countable ((hc.image p.d).mono hs))
    simpa only [compl_compl] using (@IsClosed.isOpen_compl X p.topology _ hcl)
  have hcov : ⋃₀ range U = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ p.d '' D
    · obtain ⟨z, hz, rfl⟩ := hx
      let i : D := ⟨z, hz⟩
      refine ⟨U (code i), mem_range_self _, fun j hj ↦ ?_⟩
      exact le_of_eq (congrArg code (Subtype.ext (p.d.injective hj)))
    exact ⟨U 0, mem_range_self _, fun i he ↦ (hx ⟨i.val, i.property, he⟩).elim⟩
  obtain ⟨V, hv, hvcover, hfin, href⟩ :=
    @CountablyMetacompactSpace.pointFinite_refinement X p.topology h (range U)
      (countable_range _) (forall_mem_range.mpr ho) hcov
  have bound (v : V) : ∃ n, v.val ⊆ U n := by
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := href v.val v.property
    exact ⟨n, hs⟩
  choose m hm using bound
  have pick (i : D) : ∃ v : V, p.d i.val ∈ v.val := by
    obtain ⟨s, hs, hmem⟩ := show p.d i.val ∈ ⋃₀ V from hvcover.symm ▸ mem_univ _
    exact ⟨⟨s, hs⟩, hmem⟩
  choose v hh using pick
  choose W A hw hwmem ha hsub using fun i ↦
    p.cover_trace (hv _ (v i).property) (hh i)
  let G (n : ℕ) := ⋃ i : D, ⋃ (_ : n < code i), W i
  have hgo (n : ℕ) : IsOpen (G n) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hw i
  have hgd (n : ℕ) : Dense (G n) := by
    have hf : (code ⁻¹' Iic n).Finite := (finite_Iic n).preimage hi.injOn
    apply (hd.sdiff_finite (hf.image Subtype.val)).mono
    intro z hz
    let i : D := ⟨z, hz.1⟩
    have hlt : n < code i := lt_of_not_ge fun he ↦ hz.2 ⟨i, he, rfl⟩
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hlt, hwmem i⟩⟩
  obtain ⟨z, hz, hzg⟩ := baire_pick G hgo hgd (countable_iUnion ha)
  obtain ⟨n, hn⟩ := ((hfin (p.d z)).image m).bddAbove
  obtain ⟨i, hzi⟩ := mem_iUnion.mp (hzg n)
  obtain ⟨hlt, hzW⟩ := mem_iUnion.mp hzi
  have hmem : p.d z ∈ (v i).val := hsub i ⟨hzW, fun he ↦ hz (mem_iUnion.mpr ⟨i, he⟩)⟩
  exact hlt.not_ge ((hm (v i) (hh i) i rfl).trans (hn ⟨v i, hmem, rfl⟩))


end Frame

end TopologyByExample.ColumnRefinement
