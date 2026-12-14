/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.CuratedPruningPass2Spaces
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.TriageBatch4Theorems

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
