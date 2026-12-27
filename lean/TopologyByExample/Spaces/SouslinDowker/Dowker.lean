/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Closed
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.CountableClopenSeparation
import TopologyByExample.Theorems.SparseTwin044

/-!
# A first-countable locally compact Dowker space from a Souslin tree

Above a suitable level disjoint closed sets can be separated by unions of whole
cones. The remaining clopen subspace is countable and has clopen separators too.
Any open set containing all sufficiently large ranks has countable complement,
obstructing countable paracompactness.

The argument refines the construction of M. E. Rudin, *Countable paracompactness and
Souslin's problem*, Canadian Journal of Mathematics **7** (1955), 543–547.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

open TopologicalSpace

namespace Point

variable {T : Tree} {A B : Set (Point T)}

/-- All strict cones rooted at the given level that meet `A`. -/
def saturated (a : OmegaOne) (A : Set (Point T)) : Set (Point T) :=
  {p | ∃ x, T.height x = a ∧ p ∈ cone x ∧ ∃ q ∈ A, q ∈ cone x}

/-- The union of any choice of these cones is clopen. -/
theorem clopen_saturated (a : OmegaOne) (A : Set (Point T)) :
    IsClopen (saturated a A) := by
  constructor
  · apply isOpen_compl_iff.mp
    intro p hp
    rcases le_or_gt p.ht a with h | h
    · obtain ⟨m, hm⟩ := (clopen_initial T a).isOpen p h
      refine ⟨m, fun q hq ↦ ?_⟩
      rintro ⟨x, hx, hqx, _⟩
      exact (hx.symm.trans_lt hqx.2).not_ge (hm hq)
    obtain ⟨x, hx, hxp⟩ := T.initial p.node _ h.le
    have hpx : p ∈ cone x := ⟨hxp, hx.trans_lt h⟩
    obtain ⟨m, hm⟩ := open_cone x p hpx
    refine ⟨m, fun q hq ↦ ?_⟩
    rintro ⟨y, hy, hqy, ht⟩
    have he := T.unique (hm hq).1 hqy.1 (hx.trans hy.symm)
    exact hp ⟨y, hy, he ▸ hpx, ht⟩
  · rintro p ⟨x, hx, hp, h⟩
    obtain ⟨m, hm⟩ := open_cone x p hp
    exact ⟨m, fun _ hq ↦ ⟨x, hx, hm hq, h⟩⟩

/-- A point above the chosen level lies in the saturation of any set containing it. -/
theorem mem_saturated {a : OmegaOne} {p : Point T} (hp : p ∈ A) (h : a < p.ht) :
    p ∈ saturated a A := by
  obtain ⟨x, hx, hxp⟩ := T.initial p.node _ h.le
  have hpx : p ∈ cone x := ⟨hxp, hx.trans_lt h⟩
  exact ⟨x, hx, hpx, p, hp, hpx⟩

/-- Saturation is disjoint from a prescribed disjoint closed set above a suitable level. -/
theorem exists_disjoint_saturation (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) :
    ∃ a, Disjoint (saturated a A) B := by
  obtain ⟨a, h⟩ := separate_cones ha hb hd
  refine ⟨a, disjoint_left.mpr ?_⟩
  rintro q ⟨x, hx, hq, p, hp, hpx⟩ hB
  exact h x hx p hp hpx q hB hq

instance : UltranormalSpace (Point T) where
  out A B ha hb hd := by
    obtain ⟨a, h⟩ := exists_disjoint_saturation ha hb hd
    let I := {p : Point T | p.ht ≤ a}
    have hi : IsClopen I := clopen_initial T a
    have : Countable I := countable_initial a
    have : LocallyCompactSpace I := hi.isOpen.isOpenEmbedding_subtypeVal.locallyCompactSpace
    obtain ⟨Z, hz, hA, hB⟩ := exists_clopen_separator_of_countable_locallyCompact
      (ha.preimage (continuous_subtypeVal (p := fun p ↦ p ∈ I)))
      (hb.isOpen_compl.preimage continuous_subtypeVal) (fun _ hp ↦ disjoint_left.mp hd hp)
    have hc : IsClopen (Subtype.val '' Z) :=
      ⟨hi.isClosed.isClosedMap_subtypeVal _ hz.isClosed, hi.isOpen.isOpenMap_subtypeVal _ hz.isOpen⟩
    refine ⟨_, hc.union (clopen_saturated a A), fun p hp ↦ ?_, ?_⟩
    · rcases le_or_gt p.ht a with hl | hl
      · exact Or.inl ⟨⟨p, hl⟩, hA hp, rfl⟩
      · exact Or.inr (mem_saturated hp hl)
    · rintro p hp (⟨q, hq, rfl⟩ | hq)
      · exact hB hq hp
      · exact disjoint_left.mp h hq hp

instance : NormalSpace (Point T) := normal_of_ultranormal

/-- All copies from rank `n` onwards. -/
def upper (T : Tree) (n : ℕ) : Set (Point T) := {p | n ≤ p.rank}

/-- Higher ranks together form a closed set. -/
theorem closed_upper (T : Tree) (n : ℕ) : IsClosed (upper T n) := by
  apply isOpen_compl_iff.mp
  exact fun p hp ↦ ⟨0, fun _ h hn ↦ hp (le_trans hn ((valid p).bounds h).2)⟩

/-- A closed set disjoint from all higher ranks has bounded height. -/
theorem height_bound {n : ℕ} (ha : IsClosed A) (h : Disjoint A (upper T n)) :
    ∃ a, ∀ p ∈ A, p.ht ≤ a := by
  obtain ⟨a, hd⟩ := exists_disjoint_saturation ha (closed_upper T n) h
  refine ⟨a, fun p hp ↦ le_of_not_gt fun hl ↦ ?_⟩
  obtain ⟨x, hx, hpx, ht⟩ := mem_saturated hp hl
  exact disjoint_left.mp hd (show (⟨p.node, n⟩ : Point T) ∈ saturated a A from
    ⟨x, hx, hpx, ht⟩) (Nat.le_refl n)

/-- Any sequence of open enlargements of the rank tails has nonempty intersection. -/
theorem open_enlargements (G : ℕ → Set (Point T)) (ho : ∀ n, IsOpen (G n))
    (hs : ∀ n, upper T n ⊆ G n) : (⋂ n, G n).Nonempty := by
  choose a ha using fun n ↦ height_bound (ho n).isClosed_compl
    (disjoint_left.mpr fun _ hp hq ↦ hp (hs n hq))
  obtain ⟨b, _, hb⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ a
  obtain ⟨x, hx⟩ := T.onto b
  refine ⟨⟨x, 0⟩, mem_iInter.mpr fun n ↦ ?_⟩
  by_contra hn
  exact ((hb n).trans_eq hx.symm).not_ge (ha n _ hn)

/-- The rank tails witness failure of countable metacompactness. -/
theorem not_countablyMetacompact (T : Tree) : ¬CountablyMetacompactSpace (Point T) := by
  intro h
  have ha : Antitone (upper T) := fun _ _ h _ hp ↦ h.trans hp
  have he : ⋂ n, upper T n = ∅ := eq_empty_iff_forall_notMem.mpr fun p hp ↦
    (Nat.lt_succ_self p.rank).not_ge (mem_iInter.mp hp (p.rank + 1))
  obtain ⟨G, ho, hs, hc⟩ := exists_open_supersets_of_countablyMetacompactSpace
    (upper T) (closed_upper T) ha he
  exact (open_enlargements G ho hs).ne_empty hc

/-- In particular, the space is not countably paracompact. -/
theorem not_countablyParacompact (T : Tree) : ¬CountablyParacompactSpace (Point T) :=
  fun _ ↦ not_countablyMetacompact T inferInstance

/-- The point space of a normal splitting Souslin tree is a Dowker space. -/
theorem dowker (T : Tree) : DowkerSpace (Point T) :=
  ⟨⟨inferInstance, inferInstance⟩, not_countablyParacompact T⟩

end Point

end TopologyByExample.SouslinDowker
