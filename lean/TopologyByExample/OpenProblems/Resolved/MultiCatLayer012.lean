/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DiscreteErdosStars
public import TopologyByExample.Spaces.ListWedge
import TopologyByExample.Spaces.OmegaOneTopNoetherian
import TopologyByExample.Spaces.RigidWellOrderForest
import TopologyByExample.Theorems.BiconnectedObstructions
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.MetricSigmaBasis
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WellOrderUpperSets

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer012`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: BlockFan.lean
section _Consolidated_001

/-!
# Rigid spaces with two different cofinalities at the apex

Index a family of blocks by the grid ℕ × ω₁. To distinguish them, well-order
the grid and take a reversed initial segment ending at each index, with the
upper-set topology in the reversed order. Alongside these blocks put a chain
of apex points. Every open meeting the chain must contain all blocks in some
final rectangle of the grid. The apex points are recognized by the absence
of a least neighborhood. Rigidity of the blocks follows from the corresponding
result for `UpperSetSigma` by reversing the specialization order.

No well-ordered family of block points can converge to an apex. It would need
a countable cofinal subset by the first coordinate, while any countable
family is bounded in the second coordinate. With just one apex the space is
scattered. Taking ℕ for the apex chain gives a directed set with no upper bound.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.BlockFan

open FrontierMined

private structure Index where
  row : ℕ
  col : OmegaOne

open scoped Classical in
private noncomputable instance : LinearOrder Index := linearOrderOfSTO WellOrderingRel

private instance : WellFoundedLT Index :=
  ⟨(IsWellOrder.wf (α := Index) (r := WellOrderingRel)).apply⟩

private abbrev Block := UpperSetSigma Index

private inductive Fan (A : Type)
  | tip (a : A)
  | node (q : Block)

open Fan

variable {A : Type} [LinearOrder A]

private instance : TopologicalSpace (Fan A) where
  IsOpen U :=
    (∀ {i : Index} {b d : Iic i}, node ⟨i, b⟩ ∈ U → d ≤ b → node ⟨i, d⟩ ∈ U) ∧
    (∀ {a b}, tip a ∈ U → a ≤ b → tip b ∈ U) ∧
    ∀ a, tip a ∈ U → ∃ (m : ℕ) (α : OmegaOne),
      ∀ q : Block, m ≤ q.idx.row → α ≤ q.idx.col → node q ∈ U
  isOpen_univ := ⟨fun _ _ ↦ trivial, fun _ _ ↦ trivial, fun _ _ ↦ ⟨0, ⊥, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hs ht :=
    ⟨fun h l ↦ ⟨hs.1 h.1 l, ht.1 h.2 l⟩, fun h l ↦ ⟨hs.2.1 h.1 l, ht.2.1 h.2 l⟩, by
      intro a ha
      obtain ⟨m, α, hm⟩ := hs.2.2 a ha.1
      obtain ⟨n, β, hn⟩ := ht.2.2 a ha.2
      exact ⟨max m n, max α β, fun q h k ↦
        ⟨hm q (max_le_iff.mp h).1 (max_le_iff.mp k).1,
          hn q (max_le_iff.mp h).2 (max_le_iff.mp k).2⟩⟩⟩
  isOpen_sUnion _ h :=
    ⟨fun ⟨U, hu, hx⟩ l ↦ ⟨U, hu, (h U hu).1 hx l⟩,
      fun ⟨U, hu, hx⟩ l ↦ ⟨U, hu, (h U hu).2.1 hx l⟩, by
        rintro a ⟨U, hu, hx⟩
        obtain ⟨m, α, hm⟩ := (h U hu).2.2 a hx
        exact ⟨m, α, fun q l k ↦ ⟨U, hu, hm q l k⟩⟩⟩

private def corner (m : ℕ) (α : OmegaOne) : Block :=
  let i : Index := ⟨m, α⟩
  ⟨i, i, self_mem_Iic⟩

private def cone (p : Block) : Set (Fan A) :=
  {x | ∃ q, x = node q ∧ q.idx = p.idx ∧ q.el.val ≤ p.el.val}

private theorem cone_open (p : Block) : IsOpen (cone (A := A) p) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro i b d ⟨q, e, hi, hl⟩ h
    cases e
    exact ⟨⟨i, d⟩, rfl, hi, le_trans h hl⟩
  · rintro _ _ ⟨_, e, _⟩
    cases e
  · rintro _ ⟨_, e, _⟩
    cases e

omit [LinearOrder A] in
private theorem cone_self (p : Block) : node p ∈ cone (A := A) p := ⟨p, rfl, rfl, le_rfl⟩

private theorem cone_min {p : Block} {y : Fan A} (h : y ∈ cone p) : SpecLE (node p) y := by
  rcases h with ⟨q, rfl, hq, hl⟩
  apply specLE_iff_forall_isOpen.mpr
  intro U hu hx
  cases p with | mk i b =>
    cases q with | mk j d =>
      dsimp only at hq
      subst j
      exact hu.1 hx hl

private def window (P : Index → Prop) : Set (Fan A) :=
  {x | ∀ q, x = node q → P q.idx}

private theorem window_open {P : Index → Prop} (m : ℕ) (α : OmegaOne)
    (h : ∀ i, m ≤ i.row → α ≤ i.col → P i) : IsOpen (window (A := A) P) := by
  refine ⟨?_, fun _ _ _ e ↦ (by cases e), fun _ _ ↦ ⟨m, α, ?_⟩⟩
  · rintro i b d hx _ q e
    cases e
    exact hx ⟨i, b⟩ rfl
  · rintro q l k _ e
    cases e
    exact h _ l k

omit [LinearOrder A] in
private theorem tip_window (a : A) (P : Index → Prop) : tip a ∈ window P :=
  fun _ e ↦ by cases e

private theorem tip_node (a : A) (p : Block) : ¬SpecLE (tip a) (node p) := by
  intro h
  have ho := window_open (A := A) (P := fun i ↦ p.idx.row + 1 ≤ i.row) (p.idx.row + 1) ⊥
    (fun _ h _ ↦ h)
  exact (Nat.lt_succ_self _).not_ge
    (specLE_iff_forall_isOpen.mp h _ ho (tip_window _ _) p rfl)

private theorem tip_spec {a b : A} : SpecLE (tip a) (tip b) ↔ a ≤ b := by
  constructor
  · intro h
    let U : Set (Fan A) := {x | ∀ c, x = tip c → a ≤ c}
    have ho : IsOpen U := by
      refine ⟨fun _ _ _ e ↦ (by cases e), ?_, fun _ _ ↦ ⟨0, ⊥, fun _ _ _ _ e ↦ by cases e⟩⟩
      rintro c d hc hcd _ e
      cases e
      exact le_trans (hc c rfl) hcd
    exact specLE_iff_forall_isOpen.mp h U ho (fun _ e ↦ (tip.inj e) ▸ le_rfl) b rfl
  · exact fun hab ↦ specLE_iff_forall_isOpen.mpr fun _ ho hx ↦ ho.2.1 hx hab

private theorem spec_map (e : Fan A ≃ₜ Fan A) {x y} : SpecLE (e x) (e y) ↔ SpecLE x y := by
  rw [specLE_iff_specializes, specLE_iff_specializes]
  exact ⟨fun h ↦ by simpa using h.map e.symm.continuous, fun h ↦ h.map e.continuous⟩

private theorem map_tip (e : Fan A ≃ₜ Fan A) (a : A) : ∃ b, e (tip a) = tip b := by
  cases h : e (tip a) with
  | tip b => exact ⟨b, rfl⟩
  | node p =>
    have ho := (cone_open p).preimage e.continuous
    have hx : tip a ∈ e ⁻¹' cone p := by rw [mem_preimage, h]; exact cone_self p
    obtain ⟨m, α, hm⟩ := ho.2.2 _ hx
    have he := cone_min (hm (corner m α) (le_refl m) (le_refl α))
    rw [← h] at he
    exact (tip_node a _ ((spec_map e).mp he)).elim

private theorem map_node (e : Fan A ≃ₜ Fan A) (p : Block) : ∃ q, e (node p) = node q := by
  cases h : e (node p) with
  | node q => exact ⟨q, rfl⟩
  | tip a =>
    obtain ⟨b, hb⟩ := map_tip e.symm a
    rw [← h, Homeomorph.symm_apply_apply] at hb
    cases hb

private theorem fixed_node (e : Fan A ≃ₜ Fan A) (x : Block) : e (node x) = node x := by
  choose g hg using map_node e
  choose r hr using map_node e.symm
  have cont : ∀ (k : Fan A ≃ₜ Fan A) (p : Block → Block),
      (∀ z, k (node z) = node (p z)) → Continuous p := by
    intro k p hk
    refine continuous_def.mpr fun S hs ↦ ?_
    intro i b d hb hbd
    apply (UpperSetSigma.mem_open_iff_le _ _).mpr _ S hs hb
    have ht := (spec_map k).mpr (cone_min (A := A) (p := ⟨i, d⟩)
      (y := node ⟨i, b⟩) ⟨_, rfl, rfl, hbd⟩)
    rw [hk, hk] at ht
    obtain ⟨q, hq, hi, hl⟩ := specLE_iff_forall_isOpen.mp ht _ (cone_open _) (cone_self _)
    cases hq
    exact ⟨hi.symm, hl⟩
  let iso : Block ≃ₜ Block := {
    toFun := g
    invFun := r
    left_inv := fun z ↦ node.inj (show (node (r (g z)) : Fan A) = node z by
      rw [← hr, ← hg, Homeomorph.symm_apply_apply])
    right_inv := fun z ↦ node.inj (show (node (g (r z)) : Fan A) = node z by
      rw [← hg, ← hr, Homeomorph.apply_symm_apply])
    continuous_toFun := cont e g hg
    continuous_invFun := cont e.symm r hr }
  exact (hg x).trans (congrArg node (UpperSetSigma.homeo_eq_id iso x))

private theorem tip_le [WellFoundedLT A] (e : Fan A ≃ₜ Fan A) (a : A) :
    SpecLE (tip a) (e (tip a)) := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    obtain ⟨b, hb⟩ := map_tip e a
    rw [hb, tip_spec]
    by_contra! hlt
    have hle := ih b hlt
    conv_lhs at hle => rw [← hb]
    exact hlt.not_ge (tip_spec.mp ((spec_map e).mp hle))

private instance [WellFoundedLT A] : RigidSpace (Fan A) where
  out e := by
    ext x
    cases x with
    | node p => exact fixed_node e p
    | tip a =>
      obtain ⟨b, hb⟩ := map_tip e a
      have hl := tip_le e a
      have hr := tip_le e.symm b
      rw [hb] at hl
      rw [← hb, Homeomorph.symm_apply_apply, hb] at hr
      exact hb.trans (congrArg tip (le_antisymm (tip_spec.mp hr) (tip_spec.mp hl)))

private instance : ScatteredSpace (Fan Unit) where
  eq_empty_of_preperfect S h := by
    by_contra hn
    by_cases hn' : ∃ p, node p ∈ S
    · obtain ⟨p, hp⟩ := hn'
      let T := {i : Index | ∃ z, node z ∈ S ∧ z.idx = p.idx ∧ z.el.val = i}
      have ht : T.Nonempty := ⟨_, p, hp, rfl, rfl⟩
      obtain ⟨z, hz, he, hv⟩ := wellFounded_lt.min_mem T ht
      obtain ⟨_, ⟨⟨q, rfl, hq, hl⟩, hqs⟩, ne⟩ :=
        accPt_iff_nhds.mp (h _ hz) _ ((cone_open z).mem_nhds (cone_self z))
      have hi : q.el.val ∈ T := ⟨q, hqs, hq.trans he, rfl⟩
      refine ne (congrArg node (UpperSetSigma.ext hq (le_antisymm hl ?_)))
      rw [hv]
      exact le_of_not_gt (wellFounded_lt.not_lt_min _ hi)
    obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hn
    obtain ⟨y, ⟨_, hy⟩, ne⟩ := accPt_iff_nhds.mp (h _ hx) _ univ_mem
    cases x with
    | node p => exact hn' ⟨p, hx⟩
    | tip a =>
      cases y with
      | node p => exact hn' ⟨p, hy⟩
      | tip b => exact ne (congrArg tip (Subsingleton.elim b a))

private theorem not_d : ¬DSpace (Fan ℕ) := by
  intro h
  let u := fun n : ℕ ↦ tip n
  have hd : DirectedOn SpecLE (range u) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨u (max m n), mem_range_self _, tip_spec.mpr (le_max_left m n),
      tip_spec.mpr (le_max_right m n)⟩
  obtain ⟨x, hx, -⟩ := h.exists_lub_and_mem_closure _ (range_nonempty u) hd
  have hu (n : ℕ) := hx.1 _ (mem_range_self n)
  cases x with
  | tip n => exact (Nat.lt_succ_self n).not_ge (tip_spec.mp (hu (n+1)))
  | node p => exact tip_node 0 p (hu 0)

private theorem not_well : ¬WellFilteredSpace (Fan ℕ) :=
  haveI : T0Space (Fan ℕ) := rigid_t0Space
  fun _ ↦ not_d dSpace_of_wellFilteredSpace

private theorem not_sober : ¬SoberSpace (Fan ℕ) :=
  fun _ ↦ not_well wellFilteredSpace_of_soberSpace

private theorem tip_closure (a : A) : tip a ∈ closure (range node) := by
  rw [mem_closure_iff]
  intro U hu hx
  obtain ⟨m, α, hm⟩ := hu.2.2 a hx
  exact ⟨_, hm (corner m α) (le_refl m) (le_refl α), mem_range_self _⟩

private noncomputable def column : Fan A → OmegaOne
  | tip _ => ⊥
  | node q => q.idx.col

private theorem col_open (β : OmegaOne) :
    IsOpen (window (A := A) (fun i ↦ β < i.col)) :=
  window_open 0 (Order.succ β) fun _ _ h ↦ (Order.lt_succ β).trans_le h

private theorem row_open (m : ℕ) :
    IsOpen (window (A := A) (fun i ↦ m ≤ i.row)) :=
  window_open m ⊥ fun _ h _ ↦ h

variable [Nonempty A]

private theorem not_tight : ¬CountablyTightSpace (Fan A) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨S, hs, hc, ha⟩ := h.out _ _ (tip_closure a)
  obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image column)
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp ha _ (col_open β) (tip_window _ _)
  obtain ⟨q, rfl⟩ := hs hx'
  exact (hx q rfl).not_ge (hb (mem_image_of_mem column hx'))

private theorem not_seq : ¬SequentialSpace (Fan A) :=
  fun _ ↦ not_tight (A := A) CompactHausdorff.sequential_countablyTight

private theorem not_frechet : ¬FrechetUrysohnSpace (Fan A) := fun _ ↦ not_seq (A := A) inferInstance

private theorem not_first : ¬FirstCountableTopology (Fan A) :=
  fun _ ↦ not_seq (A := A) inferInstance

private theorem not_radial : ¬RadialSpace (Fan A) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨S, hne, lo, wf, hs, ht⟩ := h.out _ _ (tip_closure a)
  have stages (m : ℕ) : ∃ b : S, ∀ t ≥ b, t.val ∈ window (fun i ↦ m ≤ i.row) :=
    eventually_atTop.mp (ht.eventually ((row_open m).mem_nhds (tip_window _ _)))
  choose b hb using stages
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
    (countable_range fun m ↦ column (b m).val)
  obtain ⟨s, hsc⟩ := eventually_atTop.mp
    (ht.eventually ((col_open β).mem_nhds (tip_window _ _)))
  obtain ⟨q, hq⟩ := hs s.property
  let m := q.idx.row + 1
  have hlt : s < b m := lt_of_not_ge fun hge ↦
    (Nat.lt_succ_self _).not_ge (hb m s hge q hq.symm)
  obtain ⟨r, hr⟩ := hs (b m).property
  have hle : column (b m).val ≤ β := hβ (mem_range_self m)
  rw [← hr] at hle
  exact (hsc (b m) hlt.le r hr.symm).not_ge hle

private theorem not_p : ¬PSpace (Fan A) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty A›
  have ho := h.isOpen_of_isGδ _ (IsGδ.iInter_of_isOpen row_open)
  obtain ⟨_, hx, ⟨q, rfl⟩⟩ := mem_closure_iff.mp (tip_closure a) _ ho
    (mem_iInter.mpr fun _ ↦ tip_window _ _)
  exact (Nat.lt_succ_self _).not_ge (mem_iInter.mp hx (q.idx.row + 1) q rfl)

private theorem not_alex : ¬AlexandrovDiscrete (Fan A) := by
  intro h
  apply not_p (A := A)
  refine ⟨fun _ hg ↦ ?_⟩
  obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
  exact isOpen_iInter hu

private theorem not_weak : ¬WeaklyLocallyCompactSpace (Fan A) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds (tip a)
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hk
  obtain ⟨m, α, hm⟩ := ho.2.2 a hx
  let V (n : ℕ) : Set (Fan A) := window (fun i ↦ i.row < n ∨ α < i.col)
  have hv (n) : IsOpen (V n) := window_open 0 (Order.succ α) fun _ _ h ↦
    Or.inr ((Order.lt_succ α).trans_le h)
  have hmono : Monotone V := by
    intro i j hij x hx q e
    exact (hx q e).imp_left (fun l ↦ l.trans_le hij)
  have hcov : K ⊆ ⋃ n, V n := by
    intro x _
    cases x with
    | tip b => exact mem_iUnion.mpr ⟨0, tip_window b _⟩
    | node p =>
      refine mem_iUnion.mpr ⟨p.idx.row + 1, ?_⟩
      rintro q e
      cases e
      exact Or.inl (Nat.lt_succ_self _)
  obtain ⟨n, hn⟩ := hc.elim_directed_cover V hv hcov hmono.directed_le
  let q := corner (max m n) α
  exact (hn (hu (hm q (le_max_left m n) (le_refl α))) q rfl).elim
    (not_lt_of_ge (le_max_right m n)) (lt_irrefl α)

private theorem not_connected : ¬LocallyConnectedSpace (Fan A) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨_, hx, ⟨q, rfl⟩⟩ := mem_closure_iff.mp (tip_closure a) _
    isOpen_connectedComponent mem_connectedComponent
  let P := fun i : Index ↦ q.idx.row + 1 ≤ i.row
  have hc : IsClopen (window (A := A) P) := by
    refine ⟨isOpen_compl_iff.mp ?_, row_open _⟩
    refine ⟨?_, ?_, ?_⟩
    · rintro i b d h _ k
      apply h
      rintro _ e
      cases e
      exact k ⟨i, d⟩ rfl
    · exact fun h ↦ (h (tip_window _ _)).elim
    · exact fun _ h ↦ (h (tip_window _ _)).elim
  exact (Nat.lt_succ_self _).not_ge (hc.connectedComponent_subset (tip_window _ _) hx q rfl)

private theorem not_path : ¬LocallyPathConnectedSpace (Fan A) :=
  fun _ ↦ not_connected (A := A) inferInstance

public section

/-- TBE-OP-8734. Rigid, scattered, not countably tight. -/
theorem op8734 : Curated100Frontier8734 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-9250. Rigid, scattered, not Alexandrov. -/
theorem op9250 : Curated100Frontier9250 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_alex⟩

/-- TBE-OP-9624. Rigid, scattered, not sequential. -/
theorem op9624 : Curated100Frontier9624 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-9733. Rigid, scattered, not Fréchet–Urysohn. -/
theorem op9733 : Curated100Frontier9733 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_frechet⟩

/-- TBE-OP-9921. Rigid, scattered, not first countable. -/
theorem op9921 : Curated100Frontier9921 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_first⟩

/-- TBE-OP-9999. Rigid, scattered, not radial. -/
theorem op9999 : Curated100Frontier9999 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10505. Rigid, scattered, not locally compact. -/
theorem op10505 : Curated100Frontier10505 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance,
    (fun _ ↦ not_weak (A := Unit) inferInstance)⟩

/-- TBE-OP-10609. Rigid, scattered, not weakly locally compact. -/
theorem op10609 : Curated100Frontier10609 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-10807. Rigid, scattered, not locally connected. -/
theorem op10807 : Curated100Frontier10807 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_connected⟩

/-- TBE-OP-10893. Rigid, scattered, not locally path connected. -/
theorem op10893 : Curated100Frontier10893 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_path⟩

/-- TBE-OP-11069. Rigid, scattered, not a $P$-space. -/
theorem op11069 : Curated100Frontier11069 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_p⟩

/-- TBE-OP-8408. Rigid, not Fréchet–Urysohn, not well-filtered. -/
theorem op8408 : Curated100Frontier8408 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_frechet, not_well⟩

/-- TBE-OP-8559. Rigid, not first countable, not well-filtered. -/
theorem op8559 : Curated100Frontier8559 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_first, not_well⟩

/-- TBE-OP-8628. Rigid, not sequential, not well-filtered. -/
theorem op8628 : Curated100Frontier8628 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_seq, not_well⟩

/-- TBE-OP-8825. Rigid, not countably tight, not a $d$-space. -/
theorem op8825 : Curated100Frontier8825 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_tight, not_d⟩

/-- TBE-OP-8892. Rigid, not a $d$-space, not sequential. -/
theorem op8892 : Curated100Frontier8892 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_d, not_seq⟩

/-- TBE-OP-9133. Rigid, not countably tight, not well-filtered. -/
theorem op9133 : Curated100Frontier9133 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_tight, not_well⟩

/-- TBE-OP-9291. Rigid, not a $d$-space, not radial. -/
theorem op9291 : Curated100Frontier9291 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_d, not_radial⟩

/-- TBE-OP-9351. Rigid, not a $d$-space, not first countable. -/
theorem op9351 : Curated100Frontier9351 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_d, not_first⟩

/-- TBE-OP-9451. Rigid, not a $d$-space, not Fréchet–Urysohn. -/
theorem op9451 : Curated100Frontier9451 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_d, not_frechet⟩

/-- TBE-OP-9459. Rigid, not radial, not well-filtered. -/
theorem op9459 : Curated100Frontier9459 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_radial, not_well⟩

/-- TBE-OP-9668. Rigid, not radial, not sober. -/
theorem op9668 : Curated100Frontier9668 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_radial, not_sober⟩

end

end TopologyByExample.OpenProblems.Solutions.BlockFan

end _Consolidated_001

-- Source: RigidBlocks.lean
section _Consolidated_002

/-!
# Rigid Alexandrov spaces assembled from initial segments

The spaces `RigidWellOrderForest I f c` (a disjoint family of reversed initial segments of a
well-order, with an optional fork and an optional chain) are developed in
`TopologyByExample.Spaces.RigidWellOrderForest`; this file applies that development to the
catalogue statements.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.RigidBlocks

open FrontierMined RigidWellOrderForest

variable {c : Bool}

private abbrev Small := RigidWellOrderForest ℕ true false

private abbrev Middle := RigidWellOrderForest ContinuumWellOrder true false

private theorem middle_card : #Middle = 𝔠 := card_eq_continuum ContinuumWellOrder.card_eq

private abbrev Big := SupercontinuumWellOrder

private instance : Uncountable Big := by
  rw [uncountable_iff_not_countable]
  exact fun _ ↦ (aleph0_le_continuum.trans_lt ((cantor 𝔠).trans
    SupercontinuumWellOrder.card_gt)).not_ge mk_le_aleph0

private abbrev Wide (c : Bool) := RigidWellOrderForest Big false c

private theorem size : 2 ^ 𝔠 < #(Wide c) :=
  SupercontinuumWellOrder.card_gt.trans_le card_le

private theorem weight : ¬WeightAtMostContinuum (Wide c) :=
  not_weightAtMostContinuum ((cantor 𝔠).trans SupercontinuumWellOrder.card_gt)

public section

/-- TBE-OP-7766. Alexandrov, rigid, not coherent. -/
theorem op7766 : Curated100Frontier7766 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-7785. Locally compact, rigid, not coherent. -/
theorem op7785 : Curated100Frontier7785 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-8044. $d$-space, rigid, not coherent. -/
theorem op8044 : Curated100Frontier8044 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-8060. Fixed-point property, rigid, not coherent. -/
theorem op8060 : Curated100Frontier8060 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-8714. Rigid, scattered, not coherent. -/
theorem op8714 : Curated100Frontier8714 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-8732. Rigid, not coherent, contains no copy of $\beta\mathbb{N}$. -/
theorem op8732 : Curated100Frontier8732 :=
  ⟨Small, inferInstance, inferInstance, not_coherentSpace, not_containsBetaNat⟩

/-- TBE-OP-9257. Rigid, second countable, not coherent. -/
theorem op9257 : Curated100Frontier9257 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9287. Countable tightness, rigid, not coherent. -/
theorem op9287 : Curated100Frontier9287 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9440. First countable, rigid, not coherent. -/
theorem op9440 : Curated100Frontier9440 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9534. Countable, rigid, not coherent. -/
theorem op9534 : Curated100Frontier9534 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9631. Rigid, has a σ-locally finite base, not coherent. -/
theorem op9631 : Curated100Frontier9631 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9663. Rigid, sequential, not coherent. -/
theorem op9663 : Curated100Frontier9663 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9716. Fréchet–Urysohn, rigid, not coherent. -/
theorem op9716 : Curated100Frontier9716 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9882. Radial, rigid, not coherent. -/
theorem op9882 : Curated100Frontier9882 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10204. Cardinality at most $2^{\mathfrak{c}}$, rigid, not coherent. -/
theorem op10204 : Curated100Frontier10204 :=
  ⟨Small, inferInstance, (card_lt_continuum.trans (cantor _)).le, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10299. Cardinality less than $\mathfrak{c}$, rigid, not coherent. -/
theorem op10299 : Curated100Frontier10299 :=
  ⟨Small, inferInstance, card_lt_continuum, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10455. Hereditarily paracompact, rigid, not coherent. -/
theorem op10455 : Curated100Frontier10455 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10496. Hereditarily separable, rigid, not coherent. -/
theorem op10496 : Curated100Frontier10496 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10624. Has a countable dispersion set, rigid, not coherent. -/
theorem op10624 : Curated100Frontier10624 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10693. Hereditarily Lindelöf, rigid, not coherent. -/
theorem op10693 : Curated100Frontier10693 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10694. Rigid, weight at most $\mathfrak{c}$, not coherent. -/
theorem op10694 : Curated100Frontier10694 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10778. Core-compact, rigid, not coherent. -/
theorem op10778 : Curated100Frontier10778 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10884. P-space, rigid, not coherent. -/
theorem op10884 : Curated100Frontier10884 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10920. Alexandrov, hereditarily paracompact, not coherent. -/
theorem op10920 : Curated100Frontier10920 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10952. Cardinality less than $\mathfrak{c}$, hereditarily paracompact, not coherent. -/
theorem op10952 : Curated100Frontier10952 :=
  ⟨Small, inferInstance, card_lt_continuum, inferInstance, not_coherentSpace⟩

/-- TBE-OP-11032. Countable, hereditarily paracompact, not coherent. -/
theorem op11032 : Curated100Frontier11032 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-11034. Hereditarily paracompact, P-space, not coherent. -/
theorem op11034 : Curated100Frontier11034 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10627. Rigid, not coherent, fails the $d$-space property. -/
theorem op10627 : Curated100Frontier10627 :=
  ⟨RigidWellOrderForest ℕ true true, inferInstance, inferInstance, not_coherentSpace, not_dSpace⟩

/-- TBE-OP-10695. Rigid, not coherent, not sober. -/
theorem op10695 : Curated100Frontier10695 :=
  ⟨RigidWellOrderForest ℕ true true, inferInstance,
    inferInstance, not_coherentSpace, not_soberSpace⟩

/-- TBE-OP-10696. Rigid, not coherent, not well-filtered. -/
theorem op10696 : Curated100Frontier10696 :=
  ⟨RigidWellOrderForest ℕ true true, inferInstance,
    inferInstance, not_coherentSpace, not_wellFilteredSpace⟩

/-- TBE-OP-8748. Rigid, scattered, not separable. -/
theorem op8748 : Curated100Frontier8748 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, not_separableSpace⟩

/-- TBE-OP-9499. Rigid, scattered, cardinality exceeding $2^{\mathfrak{c}}$. -/
theorem op9499 : Curated100Frontier9499 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, size.not_ge⟩

/-- TBE-OP-10032. Rigid, scattered, weight exceeding $\mathfrak{c}$. -/
theorem op10032 : Curated100Frontier10032 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10140. Rigid, scattered, not hereditarily separable. -/
theorem op10140 : Curated100Frontier10140 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, not_hereditarilySeparableSpace⟩

/-- TBE-OP-10777. Rigid, scattered, cardinality at least $\mathfrak{c}$. -/
theorem op10777 : Curated100Frontier10777 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, ((cantor _).trans size).not_gt⟩

/-- TBE-OP-10922. Alexandrov, rigid, fails limit point compactness. -/
theorem op10922 : Curated100Frontier10922 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, not_limitPointCompact⟩

/-- TBE-OP-10923. Alexandrov, rigid, not pseudocompact. -/
theorem op10923 : Curated100Frontier10923 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, not_pseudocompactSpace⟩

/-- TBE-OP-11153. Rigid, scattered, fails limit point compactness. -/
theorem op11153 : Curated100Frontier11153 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, not_limitPointCompact⟩

/-- TBE-OP-11155. Rigid, scattered, not pseudocompact. -/
theorem op11155 : Curated100Frontier11155 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, not_pseudocompactSpace⟩

/-- TBE-OP-9597. Rigid, not hereditarily Lindelöf, not well-filtered. -/
theorem op9597 : Curated100Frontier9597 :=
  ⟨Wide true, inferInstance, inferInstance, not_hereditarilyLindelofSpace, not_wellFilteredSpace⟩

/-- TBE-OP-10135. Rigid, fails the $d$-space property, not hereditarily Lindelöf. -/
theorem op10135 : Curated100Frontier10135 :=
  ⟨Wide true, inferInstance, inferInstance, not_dSpace, not_hereditarilyLindelofSpace⟩

/-- TBE-OP-10243. Rigid, cardinality exceeding $2^{\mathfrak{c}}$, fails the $d$-space property. -/
theorem op10243 : Curated100Frontier10243 :=
  ⟨Wide true, inferInstance, inferInstance, size.not_ge, not_dSpace⟩

/-- TBE-OP-10248. Rigid, fails ccc, fails the $d$-space property. -/
theorem op10248 : Curated100Frontier10248 :=
  ⟨Wide true, inferInstance, inferInstance, not_countableChainCondition, not_dSpace⟩

/-- TBE-OP-10255. Rigid, fails the $d$-space property, not Lindelöf. -/
theorem op10255 : Curated100Frontier10255 :=
  ⟨Wide true, inferInstance, inferInstance, not_dSpace, not_lindelofSpace⟩

/-- TBE-OP-10345. Rigid, weight exceeding $\mathfrak{c}$, not well-filtered. -/
theorem op10345 : Curated100Frontier10345 :=
  ⟨Wide true, inferInstance, inferInstance, weight, not_wellFilteredSpace⟩

/-- TBE-OP-10368. Rigid, cardinality exceeding $2^{\mathfrak{c}}$, not well-filtered. -/
theorem op10368 : Curated100Frontier10368 :=
  ⟨Wide true, inferInstance, inferInstance, size.not_ge, not_wellFilteredSpace⟩

/-- TBE-OP-10378. Rigid, fails ccc, not well-filtered. -/
theorem op10378 : Curated100Frontier10378 :=
  ⟨Wide true, inferInstance, inferInstance, not_countableChainCondition, not_wellFilteredSpace⟩

/-- TBE-OP-10392. Rigid, not Lindelöf, not well-filtered. -/
theorem op10392 : Curated100Frontier10392 :=
  ⟨Wide true, inferInstance, inferInstance, not_lindelofSpace, not_wellFilteredSpace⟩

/-- TBE-OP-10692. Rigid, cardinality exceeding $2^{\mathfrak{c}}$, not sober. -/
theorem op10692 : Curated100Frontier10692 :=
  ⟨Wide true, inferInstance, inferInstance, size.not_ge, not_soberSpace⟩

/-- TBE-OP-10701. Rigid, fails ccc, not sober. -/
theorem op10701 : Curated100Frontier10701 :=
  ⟨Wide true, inferInstance, inferInstance, not_countableChainCondition, not_soberSpace⟩

/-- TBE-OP-10711. Rigid, fails the $d$-space property, weight exceeding $\mathfrak{c}$. -/
theorem op10711 : Curated100Frontier10711 :=
  ⟨Wide true, inferInstance, inferInstance, not_dSpace, weight⟩

/-- TBE-OP-10372. Rigid, not coherent, without a countable dispersion set. -/
theorem op10372 : Curated100Frontier10372 :=
  ⟨Middle, inferInstance, inferInstance, not_coherentSpace, not_hasCountableDispersionSet⟩

/-- TBE-OP-10427. Cardinality equal to $\mathfrak{c}$, rigid, not coherent. -/
theorem op10427 : Curated100Frontier10427 :=
  ⟨Middle, inferInstance, middle_card, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10919. Alexandrov, cardinality equal to $\mathfrak{c}$, rigid. -/
theorem op10919 : Curated100Frontier10919 :=
  ⟨Middle, inferInstance, inferInstance, middle_card, inferInstance⟩

/-- TBE-OP-10948. Cardinality equal to $\mathfrak{c}$, P-space, rigid. -/
theorem op10948 : Curated100Frontier10948 :=
  ⟨Middle, inferInstance, middle_card, inferInstance, inferInstance⟩

/-- TBE-OP-10949. Cardinality equal to $\mathfrak{c}$, rigid, scattered. -/
theorem op10949 : Curated100Frontier10949 :=
  ⟨Middle, inferInstance, middle_card, inferInstance, inferInstance⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidBlocks

end _Consolidated_002

-- Source: TbeOp6700/BetaBouquetFacts.lean
section _Consolidated_003

/-!
# Further properties of the bouquet over the space of ultrafilters on ℕ

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples

open FrontierMined ListWedge

private theorem has_hasDispersionPoint : HasDispersionPoint BetaBouquet := inferInstance

private theorem has_biconnected : BiconnectedSpace BetaBouquet :=
  inferInstance

private theorem has_containsBetaNat : ContainsBetaNat BetaBouquet := inferInstance

private theorem has_t2 : T2Space BetaBouquet := inferInstance

private theorem has_kcSpace : KCSpace BetaBouquet :=
  kcSpace_of_t2Space

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace BetaBouquet := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_completelyRegular : CompletelyRegularSpace BetaBouquet := inferInstance

private theorem has_t1 : T1Space BetaBouquet :=
  inferInstance

private theorem has_t0 : T0Space BetaBouquet := by
  have := has_t1
  exact inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace BetaBouquet := by
  have := has_t0
  exact inferInstance

private theorem has_kcSquare : KCSquare BetaBouquet :=
  kcSquare_of_t2Space

private theorem has_regular : RegularSpace BetaBouquet :=
  inferInstance

private theorem has_urysohn : T25Space BetaBouquet := by
  have := has_t0
  have := has_regular
  exact t25Space_of_t0Space_of_regularSpace

private theorem has_normal : NormalSpace BetaBouquet := by
  have := BetaBouquet.paracompactSpace
  exact normalSpace_of_paracompactSpace_of_t2Space

private theorem has_fullyT4 : FullyT4Space BetaBouquet := by
  have := has_normal
  have := BetaBouquet.paracompactSpace
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

private theorem has_fullyNormal : FullyT4Space BetaBouquet ∧ T1Space BetaBouquet := by
  have := has_fullyT4
  have := has_t1
  exact fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem no_submetrizable : ¬(SubmetrizableSpace BetaBouquet) :=
  SizeTwoGapResolutions.not_submetrizableSpace_of_containsBetaNat

/-- TBE-OP-7967 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op7967 : Curated100Frontier7967 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_uniqueSequentialLimits⟩

/-- TBE-OP-7976 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op7976 : Curated100Frontier7976 :=
  ⟨BetaBouquet, inferInstance, has_completelyRegular, has_containsBetaNat,
    has_hasDispersionPoint⟩

/-- TBE-OP-8160 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8160 : Curated100Frontier8160 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_kcSpace⟩

/-- TBE-OP-8175 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8175 : Curated100Frontier8175 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_functionallyHausdorff,
    has_hasDispersionPoint⟩

/-- TBE-OP-8187 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8187 : Curated100Frontier8187 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_kcSquare⟩

/-- TBE-OP-8198 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8198 : Curated100Frontier8198 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_regular⟩

/-- TBE-OP-8216 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8216 : Curated100Frontier8216 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_t2⟩

/-- TBE-OP-8227 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8227 : Curated100Frontier8227 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_urysohn⟩

/-- TBE-OP-8238 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8238 : Curated100Frontier8238 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_urysohn⟩

/-- TBE-OP-8299 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8299 : Curated100Frontier8299 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_fullyNormal,
    has_hasDispersionPoint⟩

/-- TBE-OP-8436 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8436 : Curated100Frontier8436 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_t2⟩

/-- TBE-OP-8455 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8455 : Curated100Frontier8455 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_completelyRegular, has_containsBetaNat⟩

/-- TBE-OP-8456 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8456 : Curated100Frontier8456 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint,
    has_uniqueSequentialLimits⟩

/-- TBE-OP-8463 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8463 : Curated100Frontier8463 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_kcSquare⟩

/-- TBE-OP-8645 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8645 : Curated100Frontier8645 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_functionallyHausdorff⟩

/-- TBE-OP-8646 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8646 : Curated100Frontier8646 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_regular⟩

/-- TBE-OP-8649 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8649 : Curated100Frontier8649 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_kcSpace⟩

/-- TBE-OP-8760 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8760 : Curated100Frontier8760 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_fullyNormal⟩

/-- TBE-OP-8995 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8995 : Curated100Frontier8995 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_functionallyHausdorff, no_submetrizable⟩

/-- TBE-OP-9619 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op9619 : Curated100Frontier9619 :=
  ⟨BetaBouquet, inferInstance, has_functionallyHausdorff, has_hasDispersionPoint,
    no_submetrizable⟩

/-- TBE-OP-10288 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op10288 : Curated100Frontier10288 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_fullyNormal,
    no_submetrizable⟩

/-- TBE-OP-10320 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op10320 : Curated100Frontier10320 :=
  ⟨BetaBouquet, inferInstance, has_fullyNormal, has_hasDispersionPoint,
    no_submetrizable⟩

end TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples

end

end _Consolidated_003

-- Source: TbeOp6700/SolomonFacts.lean
section _Consolidated_004

/-!
# Further properties of the wedge with the bouquet over Solomon’s space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.SolomonFacts

open FrontierMined ListWedge

private theorem has_hasDispersionPoint : HasDispersionPoint Solomon := inferInstance

private theorem no_metacompact : ¬(MetacompactSpace Solomon) := by
  intro h
  apply ListWedge.Solomon.not_countablyMetacompactSpace
  exact inferInstance

private theorem has_biconnected : BiconnectedSpace Solomon :=
  inferInstance

/-- TBE-OP-7290 follows from the wedge with the bouquet over Solomon’s space. -/
theorem op7290 : Curated100Frontier7290 :=
  ⟨Solomon, inferInstance, has_hasDispersionPoint,
    ListWedge.Solomon.not_countablyMetacompactSpace,
    ListWedge.Solomon.not_fixedPointProperty⟩

/-- TBE-OP-7555 follows from the wedge with the bouquet over Solomon’s space. -/
theorem op7555 : Curated100Frontier7555 :=
  ⟨Solomon, inferInstance, has_hasDispersionPoint,
    ListWedge.Solomon.not_fixedPointProperty,
    no_metacompact⟩

/-- TBE-OP-7850 follows from the wedge with the bouquet over Solomon’s space. -/
theorem op7850 : Curated100Frontier7850 :=
  ⟨Solomon, inferInstance, has_biconnected,
    ListWedge.Solomon.not_fixedPointProperty, no_metacompact⟩

/-- TBE-OP-7866 follows from the wedge with the bouquet over Solomon’s space. -/
theorem op7866 : Curated100Frontier7866 :=
  ⟨Solomon, inferInstance, has_biconnected,
    ListWedge.Solomon.not_countablyMetacompactSpace,
    ListWedge.Solomon.not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.SolomonFacts

end

end _Consolidated_004

-- Source: TbeOp6720/Small.lean
section _Consolidated_005

/-!
# Further properties of the realcompact Erdős star

The results below reuse one witness. Each proof records the additional properties
needed to verify its particular conjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small

open FrontierMined

/-- The Erdős star over the discrete power set of the reals. -/
private abbrev SmallStar := PowerSetErdosStar

private theorem has_biconnected : BiconnectedSpace SmallStar := by
  have := PowerSetErdosStar.hasDispersionPoint
  exact inferInstance

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace SmallStar) := by
  intro h
  have := h
  apply PowerSetErdosStar.not_ccc
  exact countableChainCondition_of_hereditarilyLindelofSpace

private theorem has_metrizable : MetrizableSpace SmallStar := by
  have := PowerSetErdosStar.isCompletelyMetrizableSpace
  exact metrizableSpace_of_isCompletelyMetrizableSpace

private theorem no_separable : ¬(SeparableSpace SmallStar) := by
  intro h
  have := h
  apply PowerSetErdosStar.not_ccc
  exact countableChainCondition_of_separableSpace

private theorem no_lindelof : ¬(LindelofSpace SmallStar) := by
  intro h
  have := has_metrizable
  have := h
  apply no_separable
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace SmallStar) := by
  intro h
  have := h
  apply no_separable
  exact CompactHausdorff.hereditarilySeparable_separable

/-- TBE-OP-8285 follows from the realcompact Erdős star. -/
theorem op8285 : Curated100Frontier8285 :=
  ⟨SmallStar, inferInstance, has_biconnected,
    PowerSetErdosStar.realcompactSpace, no_hereditarilyLindelof⟩

/-- TBE-OP-8549 follows from the realcompact Erdős star. -/
theorem op8549 : Curated100Frontier8549 :=
  ⟨SmallStar, inferInstance, has_biconnected, PowerSetErdosStar.realcompactSpace, no_lindelof⟩

/-- TBE-OP-8742 follows from the realcompact Erdős star. -/
theorem op8742 : Curated100Frontier8742 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, no_hereditarilyLindelof⟩

/-- TBE-OP-9015 follows from the realcompact Erdős star. -/
theorem op9015 : Curated100Frontier9015 :=
  ⟨SmallStar, inferInstance, has_biconnected,
    PowerSetErdosStar.realcompactSpace, no_hereditarilySeparable⟩

/-- TBE-OP-9123 follows from the realcompact Erdős star. -/
theorem op9123 : Curated100Frontier9123 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, no_lindelof⟩

/-- TBE-OP-9553 follows from the realcompact Erdős star. -/
theorem op9553 : Curated100Frontier9553 :=
  ⟨SmallStar, inferInstance, has_biconnected, PowerSetErdosStar.realcompactSpace, no_separable⟩

/-- TBE-OP-9620 follows from the realcompact Erdős star. -/
theorem op9620 : Curated100Frontier9620 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, no_hereditarilySeparable⟩

/-- TBE-OP-9793 follows from the realcompact Erdős star. -/
theorem op9793 : Curated100Frontier9793 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.fixedPointProperty,
    PowerSetErdosStar.realcompactSpace, no_lindelof⟩

/-- TBE-OP-9812 follows from the realcompact Erdős star. -/
theorem op9812 : Curated100Frontier9812 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, PowerSetErdosStar.not_ccc⟩

/-- TBE-OP-9860 follows from the realcompact Erdős star. -/
theorem op9860 : Curated100Frontier9860 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, PowerSetErdosStar.not_weightAtMostContinuum⟩

/-- TBE-OP-10068 follows from the realcompact Erdős star. -/
theorem op10068 : Curated100Frontier10068 :=
  ⟨SmallStar, inferInstance, has_biconnected, PowerSetErdosStar.realcompactSpace,
    PowerSetErdosStar.not_weightAtMostContinuum⟩

/-- TBE-OP-10092 follows from the realcompact Erdős star. -/
theorem op10092 : Curated100Frontier10092 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, no_separable⟩

/-- TBE-OP-10296 follows from the realcompact Erdős star. -/
theorem op10296 : Curated100Frontier10296 :=
  ⟨SmallStar, inferInstance, has_biconnected,
    PowerSetErdosStar.realcompactSpace, PowerSetErdosStar.not_ccc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small

end

end _Consolidated_005

-- Source: TbeOp6720/Star.lean
section _Consolidated_006

/-!
# Further properties of the large Erdős star

The results below reuse one witness. Each proof records the additional properties
needed to verify its particular conjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star

open FrontierMined

/-- The Erdős star over the discrete double power set of the reals. -/
private abbrev LargeStar := DoublePowerSetErdosStar

private theorem has_metrizable : MetrizableSpace LargeStar := by
  have := DoublePowerSetErdosStar.isCompletelyMetrizableSpace
  exact metrizableSpace_of_isCompletelyMetrizableSpace

private theorem no_separable : ¬(SeparableSpace LargeStar) := by
  intro h
  have := h
  apply DoublePowerSetErdosStar.not_ccc
  exact countableChainCondition_of_separableSpace

private theorem no_lindelof : ¬(LindelofSpace LargeStar) := by
  intro h
  have := has_metrizable
  have := h
  apply no_separable
  exact inferInstance

private theorem no_secondCountable : ¬(SecondCountableTopology LargeStar) := by
  intro h
  have := h
  apply no_separable
  exact inferInstance

private theorem has_biconnected : BiconnectedSpace LargeStar := by
  have := DoublePowerSetErdosStar.hasDispersionPoint
  exact inferInstance

private theorem has_sigmaLocallyFiniteBase : SigmaLocallyFiniteBase LargeStar := by
  have := has_metrizable
  exact sigmaLocallyFiniteBase_of_metrizableSpace

private theorem has_t0 : T0Space LargeStar := by
  have := DoublePowerSetErdosStar.fixedPointProperty
  exact fixedPointProperty_t0Space

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum LargeStar) := by
  intro h
  have := has_t0
  have := h
  apply DoublePowerSetErdosStar.not_cardinal_le
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem has_submetrizable : SubmetrizableSpace LargeStar := by
  have := has_metrizable
  exact SubmetrizableSpace.of_metrizableSpace

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace LargeStar) := by
  intro h
  have := h
  apply no_separable
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace LargeStar) := by
  intro h
  have := h
  apply DoublePowerSetErdosStar.not_ccc
  exact countableChainCondition_of_hereditarilyLindelofSpace

private theorem has_t2 : T2Space LargeStar := by
  have := has_metrizable
  exact inferInstance

private theorem has_kcSquare : KCSquare LargeStar := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem has_regular : RegularSpace LargeStar := by
  have := has_metrizable
  exact inferInstance

private theorem has_urysohn : T25Space LargeStar := by
  have := has_t0
  have := has_regular
  exact t25Space_of_t0Space_of_regularSpace

private theorem has_kcSpace : KCSpace LargeStar := by
  have := has_t2
  exact kcSpace_of_t2Space

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace LargeStar := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_dieudonneComplete : DieudonneCompleteSpace LargeStar := by
  have := DoublePowerSetErdosStar.isCompletelyMetrizableSpace
  exact dieudonneComplete_of_completelyMetrizable

private theorem has_completelyRegular : CompletelyRegularSpace LargeStar := by
  have := has_dieudonneComplete
  exact completelyRegular_of_dieudonneComplete

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace LargeStar := by
  have := has_completelyRegular
  have := has_t0
  exact inferInstance

private theorem has_t1 : T1Space LargeStar := by
  have := has_t2
  exact inferInstance

private theorem has_perfectlyNormal : PerfectlyNormalSpace LargeStar := by
  have := has_metrizable
  exact inferInstance

private theorem has_paracompact : ParacompactSpace LargeStar := by
  have := has_metrizable
  exact paracompactSpace_of_pseudoMetrizableSpace

private theorem has_normal : NormalSpace LargeStar := by
  have := has_paracompact
  have := has_t2
  exact normalSpace_of_paracompactSpace_of_t2Space

private theorem has_fullyT4 : FullyT4Space LargeStar := by
  have := has_normal
  have := has_paracompact
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

private theorem has_fullyNormal : FullyT4Space LargeStar ∧ T1Space LargeStar := by
  have := has_fullyT4
  have := has_t1
  exact fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem has_hereditarilyParacompact : HereditarilyParacompactSpace LargeStar := by
  have := has_metrizable
  exact CompactHausdorff.metrizable_hereditarilyParacompact

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace LargeStar := by
  have := has_biconnected
  have := has_t2
  exact BiconnectedSpace.totallyPathDisconnectedSpace

/-- TBE-OP-6681 follows from the large Erdős star. -/
theorem op6681 : Curated100Frontier6681 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.hasDispersionPoint, no_lindelof⟩

/-- TBE-OP-6682 follows from the large Erdős star. -/
theorem op6682 : Curated100Frontier6682 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_metrizable,
    no_secondCountable⟩

/-- TBE-OP-6844 follows from the large Erdős star. -/
theorem op6844 : Curated100Frontier6844 :=
  ⟨LargeStar, inferInstance, has_biconnected,
    DoublePowerSetErdosStar.isCompletelyMetrizableSpace, DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-6845 follows from the large Erdős star. -/
theorem op6845 : Curated100Frontier6845 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_sigmaLocallyFiniteBase, no_lindelof⟩

/-- TBE-OP-7041 follows from the large Erdős star. -/
theorem op7041 : Curated100Frontier7041 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.hasDispersionPoint, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7061 follows from the large Erdős star. -/
theorem op7061 : Curated100Frontier7061 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_metrizable, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7283 follows from the large Erdős star. -/
theorem op7283 : Curated100Frontier7283 :=
  ⟨LargeStar, inferInstance, has_biconnected,
    DoublePowerSetErdosStar.isCompletelyMetrizableSpace, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7299 follows from the large Erdős star. -/
theorem op7299 : Curated100Frontier7299 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_metrizable,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7302 follows from the large Erdős star. -/
theorem op7302 : Curated100Frontier7302 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.fixedPointProperty, no_lindelof⟩

/-- TBE-OP-7310 follows from the large Erdős star. -/
theorem op7310 : Curated100Frontier7310 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_metrizable,
    no_secondCountable⟩

/-- TBE-OP-7345 follows from the large Erdős star. -/
theorem op7345 : Curated100Frontier7345 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.hasDispersionPoint, no_weightAtMostC⟩

/-- TBE-OP-7367 follows from the large Erdős star. -/
theorem op7367 : Curated100Frontier7367 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_metrizable,
    no_weightAtMostC⟩

/-- TBE-OP-7424 follows from the large Erdős star. -/
theorem op7424 : Curated100Frontier7424 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_sigmaLocallyFiniteBase, no_lindelof⟩

/-- TBE-OP-7507 follows from the large Erdős star. -/
theorem op7507 : Curated100Frontier7507 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-7591 follows from the large Erdős star. -/
theorem op7591 : Curated100Frontier7591 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_secondCountable⟩

/-- TBE-OP-7621 follows from the large Erdős star. -/
theorem op7621 : Curated100Frontier7621 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_hereditarilySeparable⟩

/-- TBE-OP-7629 follows from the large Erdős star. -/
theorem op7629 : Curated100Frontier7629 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-7634 follows from the large Erdős star. -/
theorem op7634 : Curated100Frontier7634 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_separable⟩

/-- TBE-OP-7638 follows from the large Erdős star. -/
theorem op7638 : Curated100Frontier7638 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_lindelof⟩

/-- TBE-OP-7664 follows from the large Erdős star. -/
theorem op7664 : Curated100Frontier7664 :=
  ⟨LargeStar, inferInstance, has_biconnected,
    DoublePowerSetErdosStar.isCompletelyMetrizableSpace, no_weightAtMostC⟩

/-- TBE-OP-7702 follows from the large Erdős star. -/
theorem op7702 : Curated100Frontier7702 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_metrizable, no_weightAtMostC⟩

/-- TBE-OP-7740 follows from the large Erdős star. -/
theorem op7740 : Curated100Frontier7740 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_sigmaLocallyFiniteBase, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7773 follows from the large Erdős star. -/
theorem op7773 : Curated100Frontier7773 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.fixedPointProperty, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7789 follows from the large Erdős star. -/
theorem op7789 : Curated100Frontier7789 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_metrizable, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7868 follows from the large Erdős star. -/
theorem op7868 : Curated100Frontier7868 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-7937 follows from the large Erdős star. -/
theorem op7937 : Curated100Frontier7937 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    no_secondCountable⟩

/-- TBE-OP-7945 follows from the large Erdős star. -/
theorem op7945 : Curated100Frontier7945 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.fixedPointProperty, no_weightAtMostC⟩

/-- TBE-OP-7978 follows from the large Erdős star. -/
theorem op7978 : Curated100Frontier7978 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_metrizable,
    no_weightAtMostC⟩

/-- TBE-OP-7983 follows from the large Erdős star. -/
theorem op7983 : Curated100Frontier7983 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_submetrizable, no_hereditarilySeparable⟩

/-- TBE-OP-7992 follows from the large Erdős star. -/
theorem op7992 : Curated100Frontier7992 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-7999 follows from the large Erdős star. -/
theorem op7999 : Curated100Frontier7999 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    no_separable⟩

/-- TBE-OP-8005 follows from the large Erdős star. -/
theorem op8005 : Curated100Frontier8005 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    no_lindelof⟩

/-- TBE-OP-8077 follows from the large Erdős star. -/
theorem op8077 : Curated100Frontier8077 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_sigmaLocallyFiniteBase,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8112 follows from the large Erdős star. -/
theorem op8112 : Curated100Frontier8112 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    no_secondCountable⟩

/-- TBE-OP-8163 follows from the large Erdős star. -/
theorem op8163 : Curated100Frontier8163 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    no_separable⟩

/-- TBE-OP-8177 follows from the large Erdős star. -/
theorem op8177 : Curated100Frontier8177 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    no_lindelof⟩

/-- TBE-OP-8192 follows from the large Erdős star. -/
theorem op8192 : Curated100Frontier8192 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-8209 follows from the large Erdős star. -/
theorem op8209 : Curated100Frontier8209 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_kcSquare,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8219 follows from the large Erdős star. -/
theorem op8219 : Curated100Frontier8219 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_t2,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8230 follows from the large Erdős star. -/
theorem op8230 : Curated100Frontier8230 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_sigmaLocallyFiniteBase, no_weightAtMostC⟩

/-- TBE-OP-8236 follows from the large Erdős star. -/
theorem op8236 : Curated100Frontier8236 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_urysohn,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8331 follows from the large Erdős star. -/
theorem op8331 : Curated100Frontier8331 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_submetrizable, no_hereditarilySeparable⟩

/-- TBE-OP-8340 follows from the large Erdős star. -/
theorem op8340 : Curated100Frontier8340 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-8347 follows from the large Erdős star. -/
theorem op8347 : Curated100Frontier8347 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_uniqueSequentialLimits, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8373 follows from the large Erdős star. -/
theorem op8373 : Curated100Frontier8373 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_kcSpace,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8434 follows from the large Erdős star. -/
theorem op8434 : Curated100Frontier8434 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_sigmaLocallyFiniteBase, no_weightAtMostC⟩

/-- TBE-OP-8449 follows from the large Erdős star. -/
theorem op8449 : Curated100Frontier8449 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_functionallyHausdorff, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8461 follows from the large Erdős star. -/
theorem op8461 : Curated100Frontier8461 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_regular,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8471 follows from the large Erdős star. -/
theorem op8471 : Curated100Frontier8471 :=
  ⟨LargeStar, inferInstance, has_completelyRegular,
    DoublePowerSetErdosStar.fixedPointProperty, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8521 follows from the large Erdős star. -/
theorem op8521 : Curated100Frontier8521 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_t1,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8569 follows from the large Erdős star. -/
theorem op8569 : Curated100Frontier8569 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_submetrizable, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8570 follows from the large Erdős star. -/
theorem op8570 : Curated100Frontier8570 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_submetrizable, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8606 follows from the large Erdős star. -/
theorem op8606 : Curated100Frontier8606 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_perfectlyNormal, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8630 follows from the large Erdős star. -/
theorem op8630 : Curated100Frontier8630 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_fullyNormal,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8725 follows from the large Erdős star. -/
theorem op8725 : Curated100Frontier8725 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_hereditarilyParacompact, no_lindelof⟩

/-- TBE-OP-8788 follows from the large Erdős star. -/
theorem op8788 : Curated100Frontier8788 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_weightAtMostC⟩

/-- TBE-OP-8946 follows from the large Erdős star. -/
theorem op8946 : Curated100Frontier8946 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_fullyNormal,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-9148 follows from the large Erdős star. -/
theorem op9148 : Curated100Frontier9148 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-9150 follows from the large Erdős star. -/
theorem op9150 : Curated100Frontier9150 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_sigmaLocallyFiniteBase, no_weightAtMostC⟩

/-- TBE-OP-9193 follows from the large Erdős star. -/
theorem op9193 : Curated100Frontier9193 :=
  ⟨LargeStar, inferInstance, has_fullyNormal, DoublePowerSetErdosStar.hasDispersionPoint,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-9228 follows from the large Erdős star. -/
theorem op9228 : Curated100Frontier9228 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_fullyNormal, no_weightAtMostC⟩

/-- TBE-OP-9307 follows from the large Erdős star. -/
theorem op9307 : Curated100Frontier9307 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_sigmaLocallyFiniteBase, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-9406 follows from the large Erdős star. -/
theorem op9406 : Curated100Frontier9406 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    no_weightAtMostC⟩

/-- TBE-OP-9792 follows from the large Erdős star. -/
theorem op9792 : Curated100Frontier9792 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_perfectlyNormal,
    no_weightAtMostC⟩

/-- TBE-OP-9853 follows from the large Erdős star. -/
theorem op9853 : Curated100Frontier9853 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    no_weightAtMostC⟩

/-- TBE-OP-9858 follows from the large Erdős star. -/
theorem op9858 : Curated100Frontier9858 :=
  ⟨LargeStar, inferInstance, has_fullyNormal, DoublePowerSetErdosStar.hasDispersionPoint,
    no_weightAtMostC⟩

/-- TBE-OP-10587 follows from the large Erdős star. -/
theorem op10587 : Curated100Frontier10587 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_totallyPathDisconnected, no_weightAtMostC⟩

/-- TBE-OP-10689 follows from the large Erdős star. -/
theorem op10689 : Curated100Frontier10689 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_totallyPathDisconnected, DoublePowerSetErdosStar.not_cardinal_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star

end

end _Consolidated_006

-- Source: WellOrderTails.lean
section _Consolidated_007

/-!
# Noetherian spaces on well-orders

The upper-set topology on a well-order is Noetherian, rigid and a P-space; the countable
ordinals with an upper-set endpoint are Noetherian, rigid, a P-space and not countably tight.
The reusable mathematics lives in `TopologyByExample.Theorems.WellOrderUpperSets` and
`TopologyByExample.Spaces.OmegaOneTopNoetherian`; this file applies it to the catalogue
statements.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.WellOrderTails

open FrontierMined

private abbrev Big := Topology.WithUpperSet SupercontinuumWellOrder

private theorem big : 2 ^ 𝔠 < #Big := SupercontinuumWellOrder.card_gt

private theorem weight : ¬WeightAtMostContinuum Big :=
  not_weightAtMostContinuum_withUpperSet _ ((cantor 𝔠).trans big)

private theorem continuum_example : Curated100Frontier10946 :=
  ⟨Topology.WithUpperSet ContinuumWellOrder, inferInstance, ContinuumWellOrder.card_eq,
    inferInstance, inferInstance⟩

private abbrev Last := OmegaOneTopNoetherian

private theorem tight : ¬CountablyTightSpace Last := OmegaOneTopNoetherian.not_countablyTightSpace

private theorem seq : ¬SequentialSpace Last := OmegaOneTopNoetherian.not_sequentialSpace

private theorem frechet : ¬FrechetUrysohnSpace Last :=
  OmegaOneTopNoetherian.not_frechetUrysohnSpace

private theorem first : ¬FirstCountableTopology Last :=
  OmegaOneTopNoetherian.not_firstCountableTopology

public section

/-- TBE-OP-9759. Noetherian, rigid, cardinality exceeding $2^{\mathfrak{c}}$. -/
theorem op9759 : Curated100Frontier9759 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, big.not_ge⟩

/-- TBE-OP-10194. Alexandrov, Noetherian, weight exceeding $\mathfrak{c}$. -/
theorem op10194 : Curated100Frontier10194 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10216. First countable, hereditarily Lindelöf, weight exceeding $\mathfrak{c}$. -/
theorem op10216 : Curated100Frontier10216 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10340. Noetherian, rigid, weight exceeding $\mathfrak{c}$. -/
theorem op10340 : Curated100Frontier10340 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10596. Hereditarily Lindelöf, P-space, weight exceeding $\mathfrak{c}$. -/
theorem op10596 : Curated100Frontier10596 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10597. Hereditarily Lindelöf, rigid, weight exceeding $\mathfrak{c}$. -/
theorem op10597 : Curated100Frontier10597 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10649. Alexandrov, hereditarily Lindelöf, weight exceeding $\mathfrak{c}$. -/
theorem op10649 : Curated100Frontier10649 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10775. Noetherian, rigid, cardinality at least $\mathfrak{c}$. -/
theorem op10775 : Curated100Frontier10775 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, (lt_trans (cantor _) big).not_gt⟩

/-- TBE-OP-10844. First countable, Noetherian, weight exceeding $\mathfrak{c}$. -/
theorem op10844 : Curated100Frontier10844 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10864. Noetherian, P-space, weight exceeding $\mathfrak{c}$. -/
theorem op10864 : Curated100Frontier10864 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10881. Hereditarily Lindelöf, rigid, cardinality exceeding $2^{\mathfrak{c}}$. -/
theorem op10881 : Curated100Frontier10881 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, big.not_ge⟩

/-- TBE-OP-10946. Cardinality equal to $\mathfrak{c}$, Noetherian, rigid. -/
theorem op10946 : Curated100Frontier10946 :=
  continuum_example

/-- TBE-OP-7926. Noetherian, rigid, uncountable tightness. -/
theorem op7926 : Curated100Frontier7926 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-8127. Core-compact, P-space, not first countable. -/
theorem op8127 : Curated100Frontier8127 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-8398. Locally compact, P-space, not first countable. -/
theorem op8398 : Curated100Frontier8398 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-8798. Core-compact, P-space, not Fréchet–Urysohn. -/
theorem op8798 : Curated100Frontier8798 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-8811. Noetherian, P-space, not sequential. -/
theorem op8811 : Curated100Frontier8811 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-8812. Noetherian, rigid, not sequential. -/
theorem op8812 : Curated100Frontier8812 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-8893. Noetherian, P-space, not Fréchet–Urysohn. -/
theorem op8893 : Curated100Frontier8893 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-8936. Locally compact, P-space, not Fréchet–Urysohn. -/
theorem op8936 : Curated100Frontier8936 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-9009. Noetherian, P-space, uncountable tightness. -/
theorem op9009 : Curated100Frontier9009 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-9085. Locally compact, P-space, uncountable tightness. -/
theorem op9085 : Curated100Frontier9085 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-9130. Locally compact, P-space, not sequential. -/
theorem op9130 : Curated100Frontier9130 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-9135. Noetherian, rigid, not Fréchet–Urysohn. -/
theorem op9135 : Curated100Frontier9135 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-9165. Noetherian, P-space, not first countable. -/
theorem op9165 : Curated100Frontier9165 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-9392. Core-compact, P-space, not sequential. -/
theorem op9392 : Curated100Frontier9392 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-9584. Hereditarily Lindelöf, rigid, uncountable tightness. -/
theorem op9584 : Curated100Frontier9584 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-9728. Noetherian, rigid, not first countable. -/
theorem op9728 : Curated100Frontier9728 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-9903. Core-compact, P-space, uncountable tightness. -/
theorem op9903 : Curated100Frontier9903 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

end

end TopologyByExample.OpenProblems.Solutions.WellOrderTails

end _Consolidated_007
