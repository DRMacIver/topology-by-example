/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DSeven.Trace

/-!
# Moving families into disjoint compact layers

Large families available beyond every compact set can be placed in disjoint
layers of one compact exhaustion. For an infinite requested size, start from
the successor cardinal and keep a large subfamily in a bounded layer.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.DSeven

open Set Filter Topology Cardinal Function

open Order

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}} {c : Prop}
  {K : CompactExhaustion X} {R : Set X}

/-- A layer of an exhaustion. -/
def layer (K : CompactExhaustion X) (m k : ℕ) := (K m)ᶜ ∩ interior (K k)

theorem layer_open [T2Space X] (m k : ℕ) : IsOpen (layer K m k) :=
  (K.isCompact m).isClosed.isOpen_compl.inter isOpen_interior

/-- Choose disjoint layers supporting successively prescribed properties. -/
theorem select_layers {P : ℕ → Set X → Prop}
    (h : ∀ n m, ∃ k, P n (layer K m k)) :
    ∃ W : ℕ → Set X, (∀ n, P n (W n)) ∧ (∀ n, W n ⊆ (K n)ᶜ) ∧
      (∀ n, ∃ k, W n ⊆ K k) ∧ Pairwise (Disjoint on W) := by
  choose k hk using h
  let f : ℕ → ℕ := Nat.rec 0 (fun n x => max (x + 1) (k n x))
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun n =>
    (Nat.lt_succ_self (f n)).trans_le (le_max_left _ _)
  let W (n : ℕ) := layer K (f n) (k n (f n))
  have hdis {i j} (hij : i < j) : Disjoint (W i) (W j) := by
    have hl : k i (f i) ≤ f j := (show k i (f i) ≤ f (i + 1) from le_max_right _ _).trans
      (hf.monotone hij)
    exact disjoint_left.mpr fun _ hi hj => hj.1 (K.subset hl (interior_subset hi.2))
  refine ⟨W, fun n => hk _ _, fun n => ?_, fun _ => ⟨_, fun _ h => interior_subset h.2⟩, ?_⟩
  · exact fun _ h ha => h.1 (K.subset (hf.id_le n) ha)
  · intro i j hij
    exact (lt_or_gt_of_ne hij).elim hdis fun h => (hdis h).symm

/-- Beyond every compact set, `R` contains families of all sizes below `κ`. -/
def Spacious (c : Prop) (K : CompactExhaustion X) (R : Set X) (κ : Cardinal.{0}) : Prop :=
  ∀ (A : Type) (_ : #A < κ) (m : ℕ), ∃ p : Pack c X A, ∀ a, p.U a ⊆ R \ K m

theorem cut {A B : Type} (p : Pack c X B) (e : A ↪ B) {V S : Set X} (ho : IsOpen V)
    (hx : ∀ a, p.x (e a) ∈ V) (hu : ∀ b, p.U b ⊆ S) :
    ∃ q : Pack c X A, ∀ a, q.U a ⊆ S ∩ V := by
  refine ⟨⟨p.x ∘ e, fun a => p.U (e a) ∩ V, fun _ => (p.op _).inter ho,
    fun a => ⟨p.mem _, hx a⟩, fun _ _ h hm => p.sep _ _ (e.injective.ne h) hm.1,
    fun hc _ _ h => (p.disj hc (e.injective.ne h)).mono inter_subset_left inter_subset_left⟩, ?_⟩
  exact fun _ _ h => ⟨hu _ h.1, h.2⟩

theorem bounded (s : Scale κ) (h : Spacious c K R κ) {A : Type} (ha : #A < κ) (m : ℕ) :
    ∃ k, ∃ p : Pack c X A, ∀ a, p.U a ⊆ R ∩ layer K m k := by
  have hpre (B : Type) (p : Pack c X B) (hu : ∀ b, p.U b ⊆ R \ K m)
      (e : A ↪ B) (k : ℕ) (hx : ∀ a, p.x (e a) ∈ K k) :
      ∃ q : Pack c X A, ∀ a, q.U a ⊆ R ∩ layer K m (k + 1) := by
    obtain ⟨q, hq⟩ := cut p e isOpen_interior (fun a => K.subset_interior_succ _ (hx a)) hu
    exact ⟨q, fun a _ hv => ⟨(hq a hv).1.1, (hq a hv).1.2, (hq a hv).2⟩⟩
  rcases lt_or_ge #A ℵ₀ with hf | hf
  · have : Finite A := lt_aleph0_iff_finite.mp hf
    obtain ⟨p, hu⟩ := h A ha m
    obtain ⟨k, hk⟩ := K.exists_superset_of_isCompact (finite_range p.x).isCompact
    exact ⟨k + 1, hpre A p hu (.refl A) k (fun a => hk (mem_range_self a))⟩
  let B := (succ #A).out
  have hB : #B = succ #A := mk_out _
  obtain ⟨p, hu⟩ := h B (hB.trans_lt
    ((succ_le_of_lt (cantor #A)).trans_lt (s.small ha))) m
  let r b := K.find (p.x b)
  obtain ⟨k, hk⟩ := infinite_pigeonhole_card r (succ #A) hB.ge (hf.trans (le_succ _))
    (by rw [(isRegular_succ hf).cof_ord, mk_nat]; exact hf.trans_lt (lt_succ _))
  obtain ⟨g⟩ := (le_succ _).trans hk
  let e : A ↪ B := g.trans (Embedding.subtype _)
  exact ⟨k + 1, hpre B p hu e k fun a => K.mem_iff_find_le.mpr (le_of_eq (g a).property)⟩

theorem countable_packs [T2Space X] (K : CompactExhaustion X) (hn : ¬CompactSpace X) :
    Spacious True K univ ℵ₀ := by
  intro A ha m
  have hh (n i : ℕ) : ∃ k, (layer K i k \ K m).Nonempty := by
    have hex : ∃ x, x ∉ K (max i m) := by
      by_contra! he
      exact hn ⟨(eq_univ_of_forall he) ▸ K.isCompact (max i m)⟩
    obtain ⟨x, hx⟩ := hex
    exact ⟨K.find x + 1, x, ⟨fun h => hx (K.subset (le_max_left _ _) h),
      K.subset_interior_succ _ (K.mem_find _)⟩, fun h => hx (K.subset (le_max_right _ _) h)⟩
  obtain ⟨W, hw, -, -, hd⟩ := select_layers
    (P := fun _ U => IsOpen U ∧ (U \ K m).Nonempty) (K := K) fun n i => by
      obtain ⟨k, hk⟩ := hh n i
      exact ⟨k, layer_open _ _, hk⟩
  choose x hx using fun i => (hw i).2
  obtain ⟨e⟩ := (show #A ≤ #ℕ from ha.le.trans_eq mk_nat.symm)
  refine ⟨⟨x ∘ e, fun a => W (e a) \ K m, fun _ => (hw _).1.sdiff (K.isCompact m).isClosed,
    fun _ => hx _, ?_, ?_⟩, fun _ _ h => ⟨trivial, h.2⟩⟩
  · exact fun _ _ h hm => disjoint_left.mp (hd (e.injective.ne h)) (hx _).1 hm.1
  · exact fun _ _ _ h => (hd (e.injective.ne h)).mono sdiff_subset sdiff_subset

end TopologyByExample.OpenProblems.Resolved.DSeven
