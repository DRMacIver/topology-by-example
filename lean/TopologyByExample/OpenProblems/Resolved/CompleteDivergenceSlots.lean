/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Cardinals.Regular
public import TopologyByExample.Forcing.Model.OrdinalAddition
public import TopologyByExample.Forcing.Square.Bound
import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reserving a block of stages for each request

In a variant of the finite-support construction in A. Dow, *Compact C-closed spaces
need not be sequential*, one request gives a branch and a bound. Reserve one stage
for every proper prefix and then one stage to select exits below the bound. This gives
a direct rule for assigning labels to nodes, by choosing the first matching slot.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Slots

open TopologyByExample.Forcing TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b i j O : ZFSet.{u}}

/-- Bound a definable sequence of fewer than ω₂ entries, internally. -/
theorem bound (hb : b ∈ aleph2In V) {f : ZFSet.{u} → ZFSet.{u}}
    (hd : Definable2 V (fun x y ↦ y = f x)) (hf : ∀ x ∈ b, f x ∈ aleph2In V) :
    ∃ δ ∈ aleph2In V, ∀ x ∈ b, f x ∈ δ := by
  have hb' := trans aleph2In_mem hb
  let g := ZFSet.pairSep (fun x y ↦ y = f x) b (aleph2In V)
  have hg : g ∈ V := pairSep_mem hd hb' aleph2In_mem
  have he (x) (hx : x ∈ b) : ZFSet.pair x (f x) ∈ g :=
    ZFSet.mem_pairSep.mpr ⟨x, hx, _, hf x hx, rfl, rfl⟩
  have hgf : ZFSet.IsFunc b (aleph2In V) g := by
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨_, he x hx, fun y hy ↦ ?_⟩⟩
    · obtain ⟨_, hx, _, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨_, -, _, -, eq, h⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      exact h
  have hs : ran g ⊆ aleph2In V := by
    intro y hy
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hgf.1 hx)).2
  have hi := hasInjectionIn_trans (ran_mem hg) hb' aleph1In_mem
    (hasInjectionIn_ran_of_func hb' hg hgf) (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hb)
  obtain ⟨δ, hδ, h⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hg) hs hi
  exact ⟨δ, hδ, fun x hx ↦ h (mem_ran.mpr ⟨x, he x hx⟩)⟩

/-- Ordinal addition stays below the internal second uncountable ordinal. -/
theorem add_mem (ha : a ∈ aleph2In V) (hb : b ∈ aleph2In V) : ordAdd a b ∈ aleph2In V := by
  have ho := isOrdinal_aleph2In (M := V)
  have hm := trans aleph2In_mem ha
  have hd : Definable2 V (fun x y ↦ y = ordAdd a x) := definable3_ordAdd.spec hm
  induction b using ZFSet.inductionOn with
  | h b ih =>
    obtain ⟨δ, hδ, h⟩ := bound hb hd fun x hx ↦ ih x hx (ho.isTransitive _ hb hx)
    refine (isOrdinal_ordAdd (ho.mem ha) (ho.mem hb)).mem_of_subset_of_mem ho ?_
      (union_mem_of_isOrdinal ho ha hδ)
    have hr : ran (wfRecGraph (ordAddStep a) b) ⊆ δ := by
      intro y hy
      obtain ⟨x, hx⟩ := mem_ran.mp hy
      obtain ⟨t, ht, eq⟩ := mem_wfRecGraph.mp hx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      exact h x ht
    unfold ordAdd
    rw [wfRec_eq, ordAddStep]
    intro y hy
    apply ZFSet.mem_union.mpr
    rcases ZFSet.mem_union.mp hy with h' | h'
    · rcases ZFSet.mem_union.mp h' with h'' | h''
      · exact .inl h''
      obtain ⟨x, hx, hyx⟩ := ZFSet.mem_sUnion.mp h''
      exact .inr ((ho.mem hδ).isTransitive _ (hr hx) hyx)
    · exact .inr (hr h')

/-- The last coordinate of a block is one step beyond the block's ω₁ levels. -/
def step (O _ r : ZFSet.{u}) := ordAdd (ZFSet.sUnion (ran r)) (insert O O)

/-- Supremum of the ends of preceding blocks. -/
def start (O b : ZFSet.{u}) := ZFSet.sUnion (ran (wfRecGraph (step O) b))

/-- Slot of a split (i < O) or of a promise (i = O). -/
def slot (O b i : ZFSet.{u}) := ordAdd (start O b) (insert i i)

/-- Recursion equation for the last slot. -/
theorem last : wfRec (step O) b = slot O b O := by
  rw [wfRec_eq]
  rfl

private theorem graph (ho : O ∈ V) : Definable2 V fun x y ↦ y = wfRec (step O) x := by
  have hsup : Definable2 V (fun x y ↦ y = ZFSet.sUnion (ran x)) := by
    have hraw := (PureDelta0.ball.{u} 1 (PureDelta0.bex_ran 1 (PureDelta0.mem 1 0))).and
      (PureDelta0.bex_ran 0 (PureDelta0.subset 0 2).not).not
    refine hraw.toDefinablePred.of_iff fun ρ _ ↦ ?_
    constructor
    · rintro ⟨h1, h2⟩
      ext x
      refine ⟨fun hx ↦ ZFSet.mem_sUnion.mpr (h1 _ hx), fun hx ↦ ?_⟩
      obtain ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx
      exact Classical.byContradiction fun hn ↦ h2 ⟨y, hy, fun h ↦ hn (h hxy)⟩
    · intro h
      refine ⟨fun x hx ↦ ZFSet.mem_sUnion.mp (h ▸ hx), ?_⟩
      rintro ⟨y, hy, h'⟩
      apply h'
      change y ⊆ ρ 1
      rw [h]
      exact fun x hx ↦ ZFSet.mem_sUnion.mpr ⟨y, hy, hx⟩
  have hi := insert_mem ho ho
  refine wfRec_definable (fun _ _ _ hr ↦ ordAdd_mem (sUnion_mem (ran_mem hr)) hi) ?_
  have ha := definable3_ordAdd (M := V)
  have hh : Definable3 V fun _ r y ↦
      ∃ s ∈ V, s = ZFSet.sUnion (ran r) ∧ y = ordAdd s (insert O O) := by
    zfdef [hsup, ha]
  refine hh.of_iff fun ρ hρ ↦ ⟨?_, ?_⟩
  · rintro ⟨s, _, rfl, h⟩
    exact h
  · exact fun h ↦ ⟨_, sUnion_mem (ran_mem (hρ 1)), rfl, h⟩


/-- Membership in the supremum defining the start. -/
theorem mem_start : i ∈ start O b ↔ ∃ a ∈ b, i ∈ slot O a O := by
  rw [start, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨t, ht, hi⟩
    obtain ⟨a, ha⟩ := mem_ran.mp ht
    obtain ⟨a', ha', eq⟩ := mem_wfRecGraph.mp ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
    exact ⟨a, ha', last ▸ hi⟩
  · rintro ⟨a, ha, hi⟩
    exact ⟨_, mem_ran.mpr ⟨a, mem_wfRecGraph.mpr ⟨a, ha, rfl⟩⟩, last.symm ▸ hi⟩

/-- All block starts are still below ω₂. -/
theorem start_mem (hb : b ∈ aleph2In V) : start (aleph1In V) b ∈ aleph2In V := by
  have ho := isOrdinal_aleph2In (M := V)
  induction b using ZFSet.inductionOn with
  | h b ih =>
    have ha (a) (ha : a ∈ b) : wfRec (step (aleph1In V)) a ∈ aleph2In V := by
      rw [last]
      exact add_mem (ih _ ha (ho.isTransitive _ hb ha)) (isLimitOrdinal_aleph2In.2.2 _
        aleph1In_mem_aleph2In)
    obtain ⟨δ, hδ, hd⟩ := bound hb (graph aleph1In_mem) ha
    have hstart : ZFSet.IsOrdinal (start (aleph1In V) b) := by
      apply isOrdinal_sUnion
      intro t ht
      obtain ⟨a, he⟩ := mem_ran.mp ht
      obtain ⟨a', ha', eq⟩ := mem_wfRecGraph.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      exact ho.mem (ha _ ha')
    refine hstart.mem_of_subset_of_mem ho ?_ hδ
    intro x hx
    obtain ⟨y, hy, hxy⟩ := mem_start.mp hx
    exact (ho.mem hδ).isTransitive _ (hd y hy) (last.symm ▸ hxy)

/-- All reserved slots are available stages of the finite support iteration. -/
theorem slot_mem (hb : b ∈ aleph2In V) (hi : i ∈ insert (aleph1In V) (aleph1In V)) :
    slot (aleph1In V) b i ∈ aleph2In V :=
  add_mem (start_mem hb) (isLimitOrdinal_aleph2In.2.2 _
    (isOrdinal_aleph2In.isTransitive _ (isLimitOrdinal_aleph2In.2.2 _ aleph1In_mem_aleph2In) hi))

/-- Slots increase with the level, so that earlier prefix labels are available. -/
theorem increasing (i₀ : ZFSet.IsOrdinal i) (j₀ : ZFSet.IsOrdinal j) (hij : i ∈ j) :
    slot O b i ∈ slot O b j := by
  have h : insert i i ∈ insert j j := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ i₀) j₀ with h | h | h
    · exact ZFSet.mem_insert_of_mem _ h
    · rw [h]
      exact ZFSet.mem_insert _ _
    · rcases ZFSet.mem_insert_iff.mp h with rfl | h'
      · exact (ZFSet.mem_irrefl _ hij).elim
      · exact (ZFSet.mem_asymm hij h').elim
  unfold slot ordAdd
  rw [wfRec_eq _ (insert j j), ordAddStep]
  exact ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨_, mem_wfRecGraph.mpr ⟨_, h, rfl⟩⟩))

/-- The start is strictly earlier than each reserved slot. -/
theorem start_lt (hb : b ∈ aleph2In V) (hi : ZFSet.IsOrdinal i) :
    start (aleph1In V) b ∈ slot (aleph1In V) b i := by
  have h := isOrdinal_aleph2In.mem (start_mem hb)
  rw [slot, ordAdd_succ h hi]
  refine h.mem_of_subset_of_mem (ZFSet.isOrdinal_succ (isOrdinal_ordAdd h hi)) ?_
    (ZFSet.mem_insert _ _)
  unfold ordAdd
  rw [wfRec_eq, ordAddStep]
  exact fun _ hx ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hx)))

/-- A request can always be evaluated before any of its reserved slots. -/
theorem after (hb : b ∈ aleph2In V) (hi : ZFSet.IsOrdinal i) :
    b ∈ slot (aleph1In V) b i := by
  have h (a) (ha : a ∈ aleph2In V) : a ⊆ start (aleph1In V) a := by
    induction a using ZFSet.inductionOn with
    | h a ih =>
      intro x hx
      have hx' := isOrdinal_aleph2In.isTransitive _ ha hx
      exact mem_start.mpr ⟨x, hx, (isOrdinal_aleph2In.mem hx').mem_of_subset_of_mem
        (isOrdinal_aleph2In.mem (slot_mem hx' (ZFSet.mem_insert _ _)))
        (ih _ hx hx') (start_lt hx' isOrdinal_aleph1In)⟩
  exact (isOrdinal_aleph2In.mem hb).mem_of_subset_of_mem
    (isOrdinal_ordAdd (isOrdinal_aleph2In.mem (start_mem hb)) (ZFSet.isOrdinal_succ hi))
    (h b hb) (start_lt hb hi)


/-- No slot from an earlier block occurs in a later block. -/
theorem earlier (ha : a ∈ b) (hb : b ∈ aleph2In V)
    (hi : i ∈ insert (aleph1In V) (aleph1In V)) (hj : ZFSet.IsOrdinal j) :
    slot (aleph1In V) a i ∈ slot (aleph1In V) b j := by
  have ha' := isOrdinal_aleph2In.isTransitive _ hb ha
  have h := start_lt hb hj
  have hsub : slot (aleph1In V) a (aleph1In V) ⊆ start (aleph1In V) b :=
    fun _ hx ↦ mem_start.mpr ⟨a, ha, hx⟩
  have hm := (isOrdinal_aleph2In.mem (slot_mem ha' (ZFSet.mem_insert _ _))).mem_of_subset_of_mem
    (isOrdinal_ordAdd (isOrdinal_aleph2In.mem (start_mem hb)) (ZFSet.isOrdinal_succ hj)) hsub h
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi'
  · exact hm
  · exact (isOrdinal_ordAdd (isOrdinal_aleph2In.mem (start_mem hb)) (ZFSet.isOrdinal_succ hj)
      ).isTransitive _ hm (increasing (isOrdinal_aleph1In.mem hi') isOrdinal_aleph1In hi')

/-- A slot determines its request index and level uniquely. -/
theorem unique (ha : a ∈ aleph2In V) (hb : b ∈ aleph2In V)
    (hi : i ∈ insert (aleph1In V) (aleph1In V))
    (hj : j ∈ insert (aleph1In V) (aleph1In V))
    (h : slot (aleph1In V) a i = slot (aleph1In V) b j) : a = b ∧ i = j := by
  have hoi := (ZFSet.isOrdinal_succ isOrdinal_aleph1In).mem hi
  have hoj := (ZFSet.isOrdinal_succ isOrdinal_aleph1In).mem hj
  have neq {x y : ZFSet.{u}} (he : x = y) (hlt : x ∈ y) : False := ZFSet.mem_irrefl y (he ▸ hlt)
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem ha) (isOrdinal_aleph2In.mem hb)
    with h' | rfl | h'
  · exact (neq h (earlier h' hb hi hoj)).elim
  · refine ⟨rfl, ?_⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous hoi hoj with h' | h' | h'
    · exact (neq h (increasing hoi hoj h')).elim
    · exact h'
    · exact (neq h.symm (increasing hoj hoi h')).elim
  · exact (neq h.symm (earlier h' ha hj hoi)).elim

/-- The full table of request, level and slot is a single ground parameter. -/
theorem exists_layout (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ L ∈ V, ∀ b i a, ZFSet.pair (ZFSet.pair b i) a ∈ L ↔
      b ∈ aleph2In V ∧ i ∈ insert (aleph1In V) (aleph1In V) ∧ a = slot (aleph1In V) b i := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hk : aleph2In V ∈ V := aleph2In_mem
  have hi := insert_mem ho ho
  have hg := graph ho
  let S (b s : ZFSet.{u}) :=
    (∀ x ∈ s, ∃ a ∈ b, ∃ t ∈ V, t = wfRec (step (aleph1In V)) a ∧ x ∈ t) ∧
    ∀ a ∈ b, ∀ t ∈ V, t = wfRec (step (aleph1In V)) a → t ⊆ s
  have hs : Definable2 V S := by unfold S; zfdef [hg]
  have he {b s} (hb : b ∈ aleph2In V) : S b s ↔ s = start (aleph1In V) b := by
    have ha (a) (ha : a ∈ b) : wfRec (step (aleph1In V)) a ∈ V := by
      rw [last]
      exact trans hk (slot_mem (isOrdinal_aleph2In.isTransitive _ hb ha) (ZFSet.mem_insert _ _))
    constructor
    · rintro ⟨h1, h2⟩
      ext x
      rw [mem_start]
      constructor
      · intro hx
        obtain ⟨a, hab, t, _, rfl, hxt⟩ := h1 x hx
        exact ⟨a, hab, last ▸ hxt⟩
      · rintro ⟨a, hab, hxa⟩
        exact h2 _ hab _ (ha a hab) rfl (last.symm ▸ hxa)
    · rintro rfl
      refine ⟨fun x hx ↦ ?_, ?_⟩
      · obtain ⟨a, hab, hxa⟩ := mem_start.mp hx
        exact ⟨a, hab, _, ha a hab, rfl, last.symm ▸ hxa⟩
      · rintro a hab _ _ rfl x hx
        exact mem_start.mpr ⟨a, hab, last ▸ hx⟩
  let Q (z a : ZFSet.{u}) := ∃ b ∈ aleph2In V, ∃ i ∈ insert (aleph1In V) (aleph1In V),
    z = ZFSet.pair b i ∧ ∃ s ∈ V, S b s ∧ a = ordAdd s (insert i i)
  have hadd := definable3_ordAdd (M := V)
  have hq : Definable2 V Q := by unfold Q; zfdef [hs, hadd]
  refine ⟨_, pairSep_mem hq (prod_mem hk hi) hk, fun b i a ↦ ?_⟩
  constructor
  · intro h
    obtain ⟨_, -, _, -, h1, b', hb, i', hi', h2, s, -, h3, h4⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    rw [(he hb).mp h3] at h4
    exact ⟨hb, hi', h4⟩
  · rintro ⟨hb, hi', rfl⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hb, hi'⟩, _, slot_mem hb hi', rfl,
      b, hb, i, hi', rfl, _, trans hk (start_mem hb), (he hb).mpr rfl, rfl⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Slots
