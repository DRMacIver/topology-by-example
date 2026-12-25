/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CurveGraphs
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# The curve of a sequence of finite graphs

The points of the curve are the threads through the sequence of finite graphs, where two threads
are identified if they are equal or adjacent at each level. The curve is a compact metrizable
space. It is connected and locally connected, and its dimension is at most one.

Fix a sequence of indices. The threads whose vertices have these indices form a connected set in
the curve. Sequences that differ infinitely often give disjoint sets, so each countable set misses
one of these sets. Hence the curve has no countable dispersion set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.GraphCurve

open Graph

/-! ### Threads -/

/-- Vertices have the discrete topology. -/
instance (G : Graph) : TopologicalSpace G.V := ⊥

instance (G : Graph) : DiscreteTopology G.V := ⟨rfl⟩

/-- A thread chooses a vertex of each graph over the previous vertex. -/
@[expose] def Thread : Type :=
  {a : ∀ n, (graph n).V // ∀ n, down (G := graph n) (a (n + 1)) = a n}

/-- The topology of threads. -/
instance : TopologicalSpace Thread := instTopologicalSpaceSubtype

/-- The vertex of a thread at a level. -/
@[expose] def Thread.at (a : Thread) (n : ℕ) : (graph n).V := a.val n

theorem down_at (a : Thread) (n : ℕ) : down (G := graph n) (a.at (n + 1)) = a.at n := a.property n

theorem continuous_at (n : ℕ) : Continuous fun a : Thread ↦ a.at n :=
  (continuous_apply n).comp continuous_subtypeVal

instance : CompactSpace Thread := by
  suffices h : IsClosed {a : ∀ n, (graph n).V | ∀ n, down (G := graph n) (a (n + 1)) = a n} from
    isCompact_iff_compactSpace.mp h.isCompact
  rw [show {a : ∀ n, (graph n).V | ∀ n, down (G := graph n) (a (n + 1)) = a n} =
    ⋂ n, {a | down (G := graph n) (a (n + 1)) = a n} from by ext; simp]
  refine isClosed_iInter fun n ↦ isClosed_eq ?_ (continuous_apply n)
  have h : Continuous (down (G := graph n) : (graph (n + 1)).V → (graph n).V) :=
    continuous_of_discreteTopology
  exact h.comp (continuous_apply (n + 1))

instance : T2Space Thread := inferInstanceAs (T2Space (Subtype _))

/-- The set of threads that satisfy a condition at a level is open and closed. -/
theorem isClopen_level (n : ℕ) (P : (graph n).V → Prop) : IsClopen {a : Thread | P (a.at n)} :=
  (isClopen_discrete {v | P v}).preimage (continuous_at n)

theorem at_eq_of_le {a b : Thread} {m n : ℕ} (h : m ≤ n) (hab : a.at n = b.at n) :
    a.at m = b.at m := by
  induction n, h using Nat.le_induction with
  | base => exact hab
  | succ n _ ih => exact ih (by rw [← down_at a n, ← down_at b n, hab])

theorem E_of_le {a b : Thread} {m n : ℕ} (h : m ≤ n) (hab : (graph n).E (a.at n) (b.at n)) :
    (graph m).E (a.at m) (b.at m) := by
  induction n, h using Nat.le_induction with
  | base => exact hab
  | succ n _ ih => exact ih (by rw [← down_at a n, ← down_at b n]; exact E_down hab)

/-- A thread can be changed above a level. The later indices are arbitrary. -/
theorem exists_extend (a : Thread) (n : ℕ) (x : (graph (n + 1)).V)
    (hx : down (G := graph n) x = a.at n) (ι : ℕ → Fin 4) :
    ∃ b : Thread, b.at (n + 1) = x ∧ (∀ k ≤ n, b.at k = a.at k) ∧
      ∀ k, n < k → ∃ h, b.at (k + 1) = up (G := graph k) (b.at k) (b.at k) (ι k) h := by
  classical
  let b (k : ℕ) : (graph k).V := Nat.rec (motive := fun k ↦ (graph k).V) (a.at 0)
    (fun k v ↦ if h : k = n then h ▸ x else if k < n then a.at (k + 1) else
      up (G := graph k) v v (ι k) ((graph k).refl v)) k
  have h1 (k : ℕ) (hk : k ≤ n) : b k = a.at k := by
    cases k with
    | zero => rfl
    | succ k =>
      change (if h : k = n then h ▸ x else if k < n then a.at (k + 1) else
        up (G := graph k) (b k) (b k) (ι k) ((graph k).refl _)) = _
      exact (dite_eq_right (by omega)).trans (ite_eq_left (by omega))
  have h2 : b (n + 1) = x := by
    change (if h : n = n then h ▸ x else if n < n then a.at (n + 1) else
        up (G := graph n) (b n) (b n) (ι n) ((graph n).refl _)) = _
    rw [dite_eq_left rfl]
  have h3 (k : ℕ) (hk : n < k) :
      b (k + 1) = up (G := graph k) (b k) (b k) (ι k) ((graph k).refl _) := by
    change (if h : k = n then h ▸ x else if k < n then a.at (k + 1) else
        up (G := graph k) (b k) (b k) (ι k) ((graph k).refl _)) = _
    exact (dite_eq_right (by omega)).trans (ite_eq_right (by omega))
  refine ⟨⟨b, fun k ↦ ?_⟩, h2, h1, fun k hk ↦ ⟨_, h3 k hk⟩⟩
  rcases lt_trichotomy k n with hk | rfl | hk
  · rw [h1 k hk.le, h1 (k + 1) hk]
    exact down_at a k
  · rw [h1 k le_rfl, h2, hx]
  · rw [h3 k hk]
    rfl

/-- There is a thread. -/
instance : Nonempty Thread :=
  ⟨⟨fun k ↦ Nat.rec (motive := fun k ↦ (graph k).V) ()
    (fun k v ↦ up (G := graph k) v v 0 ((graph k).refl v)) k, fun _ ↦ rfl⟩⟩

/-- Each vertex lies on a thread. -/
theorem exists_thread : ∀ (n : ℕ) (v : (graph n).V), ∃ a : Thread, a.at n = v
  | 0, _ => ⟨Classical.arbitrary _, rfl⟩
  | n + 1, v => by
    obtain ⟨a, ha⟩ := exists_thread n (down (G := graph n) v)
    obtain ⟨b, hb, -⟩ := exists_extend a n v ha.symm fun _ ↦ 0
    exact ⟨b, hb⟩

/-! ### The equivalence relation -/

/-- Two threads are equal or adjacent at each level. -/
@[expose] def Rel (a b : Thread) : Prop := ∀ n, (graph n).E (a.at n) (b.at n)

theorem Rel.refl (a : Thread) : Rel a a := fun n ↦ (graph n).refl _

theorem Rel.symm {a b : Thread} (h : Rel a b) : Rel b a := fun n ↦ (graph n).symm _ _ (h n)

theorem Rel.trans {a b c : Thread} (h : Rel a b) (h' : Rel b c) : Rel a c := fun n ↦ by
  rw [← down_at a n, ← down_at c n]
  exact E_down_trans (h (n + 1)) (h' (n + 1))

/-- The threads up to adjacency. -/
instance setoid : Setoid Thread := ⟨Rel, Rel.refl, Rel.symm, Rel.trans⟩

/-- The curve. -/
@[expose] def Curve : Type := Quotient setoid

/-- The quotient topology. -/
instance : TopologicalSpace Curve := instTopologicalSpaceQuotient

/-- The projection from the threads to the curve. -/
@[expose] def q (a : Thread) : Curve := Quotient.mk _ a

theorem continuous_q : Continuous q := continuous_quotient_mk'

theorem q_surjective : Function.Surjective q := Quotient.mk_surjective

theorem q_eq {a b : Thread} : q a = q b ↔ Rel a b := Quotient.eq

instance : CompactSpace Curve := inferInstanceAs (CompactSpace (Quotient _))

instance : Nonempty Curve := ⟨q (Classical.arbitrary _)⟩

theorem isClosed_rel : IsClosed {p : Thread × Thread | Rel p.1 p.2} := by
  rw [show {p : Thread × Thread | Rel p.1 p.2} =
    ⋂ n, {p | (graph n).E (p.1.at n) (p.2.at n)} from by ext; simp [Rel]]
  refine isClosed_iInter fun n ↦ ?_
  exact (isClosed_discrete {p : (graph n).V × (graph n).V | (graph n).E p.1 p.2}).preimage
    (((continuous_at n).comp continuous_fst).prodMk ((continuous_at n).comp continuous_snd))

theorem isClosed_image {K : Set Thread} (hK : IsClosed K) : IsClosed (q '' K) := by
  have h0 : IsQuotientMap q := isQuotientMap_quotient_mk'
  rw [← h0.isClosed_preimage]
  have h : q ⁻¹' (q '' K) = Prod.snd '' ({p : Thread × Thread | Rel p.1 p.2} ∩ K ×ˢ univ) := by
    ext b
    constructor
    · rintro ⟨a, ha, hab⟩
      exact ⟨(a, b), ⟨q_eq.mp hab, ha, trivial⟩, rfl⟩
    · rintro ⟨⟨a, b⟩, ⟨hab, ha, -⟩, rfl⟩
      exact ⟨a, ha, q_eq.mpr hab⟩
  rw [h]
  exact ((isClosed_rel.inter (hK.prod isClosed_univ)).isCompact.image continuous_snd).isClosed

/-- Two compact sets of threads that are close at each level contain related threads. -/
theorem exists_rel {K L : Set Thread} (hK : IsClosed K) (hL : IsClosed L) (k : ℕ)
    (h : ∀ n, k ≤ n → ∃ a ∈ K, ∃ b ∈ L, (graph n).E (a.at n) (b.at n)) :
    ∃ a ∈ K, ∃ b ∈ L, Rel a b := by
  let S (n : ℕ) : Set (Thread × Thread) :=
    K ×ˢ L ∩ {p | (graph (k + n)).E (p.1.at (k + n)) (p.2.at (k + n))}
  have hS (n : ℕ) : IsClosed (S n) := by
    refine (hK.prod hL).inter ?_
    exact (isClosed_discrete {p : (graph (k + n)).V × (graph (k + n)).V |
      (graph (k + n)).E p.1 p.2}).preimage
      (((continuous_at _).comp continuous_fst).prodMk ((continuous_at _).comp continuous_snd))
  obtain ⟨⟨a, b⟩, hab⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S
    (fun n p hp ↦ ⟨hp.1, E_of_le (Nat.le_succ (k + n)) hp.2⟩)
    (fun n ↦ by
      obtain ⟨a, ha, b, hb, hab⟩ := h (k + n) (by omega)
      exact ⟨(a, b), ⟨ha, hb⟩, hab⟩) (hS 0).isCompact hS
  have h1 := mem_iInter.mp hab
  exact ⟨a, (h1 0).1.1, b, (h1 0).1.2, fun n ↦ E_of_le (by omega : n ≤ k + n) (h1 n).2⟩

/-- The points all of whose threads are close to a vertex. -/
@[expose] def star (n : ℕ) (v : (graph n).V) : Set Curve := (q '' {a | ¬ (graph n).E (a.at n) v})ᶜ

theorem isOpen_star (n : ℕ) (v : (graph n).V) : IsOpen (star n v) :=
  (isClosed_image (isClopen_level n fun w ↦ ¬ (graph n).E w v).isClosed).isOpen_compl

theorem mem_star {n : ℕ} {v : (graph n).V} {a : Thread} :
    q a ∈ star n v ↔ ∀ b, Rel a b → (graph n).E (b.at n) v := by
  constructor
  · intro h b hab
    by_contra hb
    exact h ⟨b, hb, (q_eq.mpr hab).symm⟩
  · rintro h ⟨b, hb, hab⟩
    exact hb (h b (q_eq.mp hab).symm)

theorem self_mem_star (n : ℕ) (a : Thread) : q a ∈ star n (a.at n) :=
  mem_star.mpr fun _ h ↦ h.symm n

theorem star_subset (n : ℕ) (v : (graph n).V) :
    star n v ⊆ q '' {b | (graph n).E (b.at n) v} := by
  intro x hx
  obtain ⟨b, rfl⟩ := q_surjective x
  exact ⟨b, mem_star.mp hx b (Rel.refl b), rfl⟩

/-- Neighbourhoods contain the threads that are close at some level. -/
theorem exists_level {W : Set Curve} (hW : IsOpen W) {a : Thread} (ha : q a ∈ W) (k : ℕ) :
    ∃ n, k ≤ n ∧ q '' {b | (graph n).E (b.at n) (a.at n)} ⊆ W := by
  by_contra! hcon
  obtain ⟨b, hb, c, rfl, hbc⟩ := exists_rel (hW.isClosed_compl.preimage continuous_q)
    (isClosed_singleton (x := a)) k fun n hn ↦ by
      obtain ⟨_, ⟨b, hb, rfl⟩, hbW⟩ := not_subset.mp (hcon n hn)
      exact ⟨b, hbW, a, rfl, hb⟩
  exact hb ((q_eq.mpr hbc).symm ▸ ha)

instance : T2Space Curve := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨a, rfl⟩ := q_surjective x
  obtain ⟨b, rfl⟩ := q_surjective y
  obtain ⟨n, hn⟩ := not_forall.mp fun h ↦ hxy (q_eq.mpr h)
  refine ⟨_, _, isOpen_star (n + 1) (a.at (n + 1)), isOpen_star (n + 1) (b.at (n + 1)),
    self_mem_star _ a, self_mem_star _ b, disjoint_left.mpr fun z hz hz' ↦ hn ?_⟩
  obtain ⟨c, rfl⟩ := q_surjective z
  rw [← down_at a n, ← down_at b n]
  exact E_down_trans ((graph (n + 1)).symm _ _ (mem_star.mp hz c (Rel.refl c)))
    (mem_star.mp hz' c (Rel.refl c))

instance : SecondCountableTopology Curve := by
  have h : IsTopologicalBasis (range fun p : Σ n, (graph n).V ↦ star p.1 p.2) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x W hx hW ↦ ?_
    · rintro _ ⟨p, rfl⟩
      exact isOpen_star _ _
    · obtain ⟨a, rfl⟩ := q_surjective x
      obtain ⟨n, -, hn⟩ := exists_level hW hx 0
      exact ⟨_, ⟨⟨n, a.at n⟩, rfl⟩, self_mem_star n a, (star_subset n _).trans hn⟩
  exact h.secondCountableTopology (countable_range _)

instance : MetrizableSpace Curve := metrizableSpace_of_t3_secondCountable Curve

instance : IsCompletelyMetrizableSpace Curve := by
  let := metrizableSpaceMetric Curve
  infer_instance

/-! ### Connected sets -/

/-- The vertices of a set of threads at a level. -/
@[expose] def level (K : Set Thread) (n : ℕ) : Set (graph n).V := (fun a : Thread ↦ a.at n) '' K

/-- A closed set of threads with connected levels gives a connected set in the curve. -/
theorem isPreconnected_image {K : Set Thread} (hK : IsClosed K) (k : ℕ)
    (h : ∀ n, k ≤ n → (graph n).Conn (level K n)) : IsPreconnected (q '' K) := by
  rw [isPreconnected_closed_iff]
  rintro s t hs ht hst ⟨_, ⟨a, ha, rfl⟩, has⟩ ⟨_, ⟨b, hb, rfl⟩, hbt⟩
  obtain ⟨c, hc, d, hd, hcd⟩ := exists_rel (hK.inter (hs.preimage continuous_q))
    (hK.inter (ht.preimage continuous_q)) k fun n hn ↦ by
      by_cases hall : level (K ∩ q ⁻¹' s) n = level K n
      · obtain ⟨c, hc, hcb⟩ := hall.symm.subset (mem_image_of_mem _ hb)
        refine ⟨c, hc, b, ⟨hb, hbt⟩, ?_⟩
        dsimp only at hcb
        rw [hcb]
        exact (graph n).refl _
      · obtain ⟨_, ⟨c, hc, rfl⟩, _, ⟨d, hd, rfl⟩, hd', hcd⟩ := (h n hn).exists_edge
          (image_mono inter_subset_left) ⟨_, mem_image_of_mem _ ⟨ha, has⟩⟩ hall
        refine ⟨c, hc, d, ⟨hd, ?_⟩, hcd⟩
        exact (hst (mem_image_of_mem _ hd)).resolve_left fun hds ↦ hd' ⟨d, ⟨hd, hds⟩, rfl⟩
  exact ⟨q c, ⟨c, hc.1, rfl⟩, hc.2, (q_eq.mpr hcd).symm ▸ hd.2⟩

theorem conn_cylinder {k : ℕ} {A : Set (graph k).V} (hA : (graph k).Conn A) (n : ℕ)
    (hn : k ≤ n) : (graph n).Conn (level {a | a.at k ∈ A} n) := by
  induction n, hn using Nat.le_induction with
  | base =>
    rw [show level {a | a.at k ∈ A} k = A from ?_]
    · exact hA
    · ext v
      constructor
      · rintro ⟨a, ha, rfl⟩
        exact ha
      · intro hv
        obtain ⟨a, rfl⟩ := exists_thread k v
        exact ⟨a, hv, rfl⟩
  | succ n hn ih =>
    have h := ih.preimage
    rw [show down (G := graph n) ⁻¹' level {a | a.at k ∈ A} n = level {a | a.at k ∈ A} (n + 1)
      from ?_] at h
    · exact h
    · ext v
      constructor
      · rintro ⟨a, ha, hav⟩
        obtain ⟨b, hb⟩ := exists_thread (n + 1) v
        refine ⟨b, ?_, hb⟩
        change b.at k ∈ A
        rw [at_eq_of_le hn (show b.at n = a.at n by rw [← down_at, hb]; exact hav.symm)]
        exact ha
      · rintro ⟨a, ha, rfl⟩
        exact ⟨a, ha, (down_at a n).symm⟩

theorem conn_ball (G : Graph) (v : G.V) : G.Conn {w | G.E w v} := by
  intro B hB ⟨x, hx⟩ hcl
  have h1 : v ∈ B := hcl x hx v (G.refl v) (hB hx)
  exact hB.antisymm fun w hw ↦ hcl v h1 w hw (G.symm _ _ hw)

instance : ConnectedSpace Curve := by
  have h : IsPreconnected (q '' {a | a.at 0 ∈ (univ : Set (graph 0).V)}) :=
    isPreconnected_image (isClopen_level 0 _).isClosed 0 (conn_cylinder (conn_univ 0))
  rw [show {a : Thread | a.at 0 ∈ (univ : Set (graph 0).V)} = univ from by ext; simp,
    image_univ, q_surjective.range_eq] at h
  exact { isPreconnected_univ := h, toNonempty := inferInstance }

instance : LocallyConnectedSpace Curve := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro x U hU
  obtain ⟨W, hWU, hW, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨a, rfl⟩ := q_surjective x
  obtain ⟨n, -, hn⟩ := exists_level hW hx 0
  refine ⟨_, Filter.mem_of_superset ((isOpen_star n _).mem_nhds (self_mem_star n a))
    (star_subset n _), ?_, hn.trans hWU⟩
  exact isPreconnected_image (isClopen_level n fun w ↦ (graph n).E w (a.at n)).isClosed n
    (conn_cylinder (conn_ball _ _))

/-! ### Dimension -/

/-- Each open cover is refined by the closed sets of a level. -/
theorem exists_uniform_level {ι : Type*} (U : ι → Set Curve) (hU : ∀ i, IsOpen (U i))
    (hcov : ⋃ i, U i = univ) :
    ∃ n, ∀ v : (graph n).V, ∃ i, q '' {b | (graph n).E (b.at n) v} ⊆ U i := by
  by_contra! hcon
  let S (n : ℕ) : Set Thread :=
    {a | ∀ i, ¬ q '' {b | (graph n).E (b.at n) (a.at n)} ⊆ U i}
  obtain ⟨a, ha⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S
    (fun n a ha i hi ↦ ha (i := i) ((image_mono fun b hb ↦ E_of_le (Nat.le_succ n) hb).trans hi))
    (fun n ↦ by
      obtain ⟨v, hv⟩ := hcon n
      obtain ⟨a, rfl⟩ := exists_thread n v
      exact ⟨a, hv⟩)
    (isClopen_level 0 fun v ↦ ∀ i, ¬ q '' {b | (graph 0).E (b.at 0) v} ⊆ U i).isClosed.isCompact
    fun n ↦ (isClopen_level n fun v ↦ ∀ i, ¬ q '' {b | (graph n).E (b.at n) v} ⊆ U i).isClosed
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ (q a)))
  obtain ⟨n, -, hn⟩ := exists_level (hU i) hi 0
  exact mem_iInter.mp ha n i hn

/-- The dimension of the curve is at most one. -/
theorem dimAtMostOne : DimAtMostOneSpace Curve := by
  refine ⟨fun m U hU hcov ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_uniform_level U hU hcov
  choose f hf using hn
  let S (i : Fin m) : Set Thread :=
    {a | f (a.at n) ≠ i ∧ f (other (G := graph n) (a.at (n + 1))) ≠ i}
  have hS (i : Fin m) : IsClosed (S i) :=
    (isClopen_level n fun v ↦ f v ≠ i).isClosed.inter
      (isClopen_level (n + 1) fun v ↦ f (other (G := graph n) v) ≠ i).isClosed
  have key (a : Thread) (i : Fin m) (h : q a ∈ (q '' S i)ᶜ) :
      f (a.at n) = i ∨ f (other (G := graph n) (a.at (n + 1))) = i := by
    by_contra! hcon
    exact h ⟨a, hcon, rfl⟩
  refine ⟨fun i ↦ (q '' S i)ᶜ, fun i ↦ (isClosed_image (hS i)).isOpen_compl, fun i x hx ↦ ?_,
    eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨a, rfl⟩ := q_surjective x
    rcases key a i hx with rfl | rfl
    · exact hf _ ⟨a, (graph n).refl _, rfl⟩
    · refine hf _ ⟨a, ?_, rfl⟩
      have := E_other (G := graph n) (a.at (n + 1))
      rwa [down_at] at this
  · obtain ⟨a, rfl⟩ := q_surjective x
    refine mem_iUnion.mpr ⟨f (a.at n), ?_⟩
    rintro ⟨b, ⟨hb, hb'⟩, hab⟩
    rcases E_iff.mp (q_eq.mp hab (n + 1)) with h | ⟨h, -, -⟩
    · rw [down_at, down_at] at h
      exact hb (by rw [h])
    · rw [down_at] at h
      exact hb' (by rw [← h])
  · obtain ⟨a, rfl⟩ := q_surjective x
    refine (ncard_le_ncard (t := {f (a.at n), f (other (G := graph n) (a.at (n + 1)))})
      (fun i hi ↦ ?_) (toFinite _)).trans ((ncard_insert_le _ _).trans (by rw [ncard_singleton]))
    exact (key a i hi).imp Eq.symm Eq.symm

/-! ### Countable sets do not disperse the curve -/

/-- The index sequence of a binary sequence. Each term is repeated infinitely often. -/
@[expose] def code (β : ℕ → Bool) (n : ℕ) : Fin 4 := if β n.unpair.1 then 1 else 0

/-- The threads with a given index sequence. -/
@[expose] def Coded (β : ℕ → Bool) : Set Thread :=
  {a | ∀ n, idx (G := graph n) (a.at (n + 1)) = code β n}

theorem isClosed_coded (β : ℕ → Bool) : IsClosed (Coded β) := by
  rw [show Coded β = ⋂ n, {a | idx (G := graph n) (a.at (n + 1)) = code β n} from by
    ext; simp [Coded]]
  exact isClosed_iInter fun n ↦
    (isClopen_level (n + 1) fun v ↦ idx (G := graph n) v = code β n).isClosed

theorem exists_coded (β : ℕ → Bool) (n : ℕ) {a : Thread} (ha : a ∈ Coded β) (w : (graph n).V)
    (h : (graph n).E (a.at n) w) :
    ∃ b ∈ Coded β, b.at (n + 1) = up (G := graph n) (a.at n) w (code β n) h ∧
      ∀ k, n < k → ∃ h, b.at (k + 1) = up (G := graph k) (b.at k) (b.at k) (code β k) h := by
  obtain ⟨b, h1, h2, h3⟩ := exists_extend a n (up (G := graph n) (a.at n) w (code β n) h) rfl
    (code β)
  refine ⟨b, fun k ↦ ?_, h1, h3⟩
  rcases lt_trichotomy k n with hk | rfl | hk
  · rw [h2 (k + 1) hk]
    exact ha k
  · rw [h1]
    rfl
  · obtain ⟨h, h4⟩ := h3 k hk
    rw [h4]
    rfl

theorem coded_nonempty (β : ℕ → Bool) : (Coded β).Nonempty :=
  ⟨⟨fun k ↦ Nat.rec (motive := fun k ↦ (graph k).V) ()
    (fun k v ↦ up (G := graph k) v v (code β k) ((graph k).refl v)) k, fun _ ↦ rfl⟩, fun _ ↦ rfl⟩

theorem isPreconnected_coded (β : ℕ → Bool) : IsPreconnected (q '' Coded β) := by
  refine isPreconnected_image (isClosed_coded β) 0 fun n _ ↦ ?_
  induction n with
  | zero =>
    intro B hB ⟨x, hx⟩ _
    exact hB.antisymm fun y _ ↦ (show x = y from rfl) ▸ hx
  | succ n ih =>
    refine Conn.lift (G := graph n) (ih (by omega)) ?_ (code β n) ?_
    · rintro _ ⟨a, ha, rfl⟩
      exact ⟨a, ha, (down_at a n).symm⟩
    · rintro _ w h ⟨a, ha, rfl⟩ -
      obtain ⟨b, hb, h1, -⟩ := exists_coded β n ha w h
      exact ⟨b, hb, h1⟩

theorem coded_not_subsingleton (β : ℕ → Bool) : ¬ (q '' Coded β).Subsingleton := by
  intro hs
  obtain ⟨a, ha⟩ := coded_nonempty β
  let u (i : Fin 4) : (graph 1).V := up (G := graph 0) () () i trivial
  have hu (i : Fin 4) : (graph 1).E (a.at 1) (u i) := Or.inl rfl
  obtain ⟨b, hb, hb1, hb2⟩ := exists_coded β 1 ha (u 0) (hu 0)
  obtain ⟨c, hc, hc1, hc2⟩ := exists_coded β 1 ha (u 1) (hu 1)
  have h := q_eq.mp (hs (mem_image_of_mem q hb) (mem_image_of_mem q hc)) 3
  have hbc : b.at 2 ≠ c.at 2 := by
    rw [hb1, hc1]
    intro h
    have h1 : u 0 = u 1 := congrArg (other (G := graph 1)) h
    have h2 : (0 : Fin 4) = 1 := congrArg (idx (G := graph 0)) h1
    exact absurd h2 (by decide)
  obtain ⟨_, h1⟩ := hb2 2 (by omega)
  obtain ⟨_, h2⟩ := hc2 2 (by omega)
  rw [h1, h2] at h
  rcases E_iff.mp h with h | ⟨h, -, -⟩
  · exact hbc h
  · exact hbc h.symm

theorem coded_injective {β γ : ℕ → Bool} {x : Curve} (hx : x ∈ q '' Coded β)
    (hx' : x ∈ q '' Coded γ) : β = γ := by
  obtain ⟨a, ha, rfl⟩ := hx
  obtain ⟨b, hb, hab⟩ := hx'
  have hab := (q_eq.mp hab).symm
  have h1 : ∃ N, ∀ n, N ≤ n → code β n = code γ n := by
    by_cases h : ∀ n, a.at n = b.at n
    · exact ⟨0, fun n _ ↦ by rw [← ha n, ← hb n, h]⟩
    · push Not at h
      obtain ⟨N, hN⟩ := h
      refine ⟨N, fun n hn ↦ ?_⟩
      rcases E_iff.mp (hab (n + 1)) with h | ⟨-, -, h⟩
      · rw [down_at, down_at] at h
        exact absurd (at_eq_of_le hn h) hN
      · rw [← ha n, ← hb n, h]
  obtain ⟨N, hN⟩ := h1
  funext j
  have h2 := hN (Nat.pair j N) (Nat.right_le_pair j N)
  rw [code, code, Nat.unpair_pair] at h2
  dsimp only at h2
  by_cases h3 : β j <;> by_cases h4 : γ j <;> simp_all

/-- The curve has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Curve := by
  rintro ⟨D, hD, hdis⟩
  have h1 : {β : ℕ → Bool | (q '' Coded β ∩ D).Nonempty}.Countable := by
    have h2 := hD.to_subtype
    choose f hf using fun β : {β : ℕ → Bool | (q '' Coded β ∩ D).Nonempty} ↦ β.property
    refine Function.Injective.countable (f := fun β ↦ (⟨f β, (hf β).2⟩ : D)) fun β γ h ↦ ?_
    have h3 : f β = f γ := congrArg Subtype.val h
    exact Subtype.ext (coded_injective (hf β).1 (h3 ▸ (hf γ).1))
  obtain ⟨β, hβ⟩ : ∃ β : ℕ → Bool, ¬ (q '' Coded β ∩ D).Nonempty := by
    by_contra! hcon
    have h2 : (univ : Set (ℕ → Bool)).Countable := h1.mono fun β _ ↦ hcon β
    have h3 := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp h2)
    refine h3.not_gt ?_
    simpa using Cardinal.cantor Cardinal.aleph0
  refine coded_not_subsingleton β (hdis _ (fun x hx hxD ↦ hβ ⟨x, hx, hxD⟩)
    (isPreconnected_coded β))

instance : Nontrivial Curve := by
  obtain ⟨x, -, y, -, h⟩ := not_subsingleton_iff.mp (coded_not_subsingleton fun _ ↦ true)
  exact ⟨x, y, h⟩

end TopologyByExample.OpenProblems.Resolved.GraphCurve
