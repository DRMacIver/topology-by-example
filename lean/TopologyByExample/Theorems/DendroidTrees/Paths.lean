/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DendroidTrees.Graph
public import TopologyByExample.Theorems.DendroidTrees.Hulls

/-!
# Contact graphs of compact families of subcontinua

The family has multiplicity at most two. Along a given member, an intersecting
subcontinuum covered by other members meets only one of them. This gives a
direct comparison of connected intersections in the space and in the graph.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
It was integrated into the library by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.DendroidTrees

variable {X V : Type} [MetricSpace X] [TopologicalSpace V]

/-- A compact family of subcontinua of multiplicity at most two, with finite
subcovers of every arc. -/
structure Family (X V : Type) [MetricSpace X] [TopologicalSpace V] where
  /-- Subcontinuum assigned to a vertex. -/
  D : V → Set X
  /-- The incidence relation is closed. -/
  closed : IsClosed {p : V × X | p.2 ∈ D p.1}
  /-- Each member is connected and nonempty. -/
  conn : ∀ v, IsConnected (D v)
  /-- No point belongs to three distinct members. -/
  order : ∀ x v w u, x ∈ D v → x ∈ D w → x ∈ D u → v ≠ w → v ≠ u → w = u
  /-- Every arc admits a finite subcover. -/
  arcs : ∀ p : I → X, Continuous p → ∃ A : Set V, A.Finite ∧ range p ⊆ ⋃ v ∈ A, D v

namespace Family

variable (d : Family X V)

/-- Union of the subcontinua indexed by a vertex set. -/
def body (A : Set V) := ⋃ v ∈ A, d.D v

/-- Vertices restricted to `A` whose subcontinua meet `K`. -/
def hits (A : Set V) (K : Set X) := {v | v ∈ A ∧ (d.D v ∩ K).Nonempty}

/-- Contact graph rooted at `o`; ancestors cannot be omitted from a finite connected
vertex set joining a vertex to the root. -/
def required (o y x : V) : Prop :=
  ∀ A : Set V, A.Finite → IsConnected (d.body A) → o ∈ A → x ∈ A → y ∈ A

variable {d} {A B : Set V} {K : Set X} {v w : V} {x : X}

/-- Membership in a union of subcontinua. -/
theorem mem : x ∈ d.body A ↔ ∃ z ∈ A, x ∈ d.D z := by
  simp only [body, mem_iUnion, exists_prop]

/-- Each member is contained in the union. -/
theorem subset (hv : v ∈ A) : d.D v ⊆ d.body A := fun _ hx ↦ mem.mpr ⟨v, hv, hx⟩

/-- Monotonicity of the union. -/
theorem mono (h : A ⊆ B) : d.body A ⊆ d.body B := by
  intro x hx
  obtain ⟨u, hu, hux⟩ := mem.mp hx
  exact mem.mpr ⟨u, h hu, hux⟩

/-- Unions commute with the operation of taking the represented subset. -/
theorem union (d : Family X V) (A B : Set V) : d.body (A ∪ B) = d.body A ∪ d.body B :=
  biUnion_union _ _ _

/-- The union represented by a singleton is its assigned member. -/
theorem singleton (d : Family X V) (v : V) : d.body {v} = d.D v := by simp only [body,
    mem_singleton_iff, iUnion_iUnion_eq_left]

variable [CompactSpace X] [CompactSpace V] [T2Space V]

omit [T2Space V] in
/-- A closed set of vertices represents a compact subset. -/
theorem compact (d : Family X V) (h : IsClosed A) : IsCompact (d.body A) := by
  let U := {p : V × X | p.2 ∈ d.D p.1}
  have he : d.body A = Prod.snd '' (U ∩ Prod.fst ⁻¹' A) := by
    ext z
    rw [mem]
    constructor
    · rintro ⟨u, hu, hz⟩
      exact ⟨(u, z), ⟨hz, hu⟩, rfl⟩
    · rintro ⟨p, ⟨hu, hp⟩, rfl⟩
      exact ⟨p.1, hp, hu⟩
  rw [he]
  exact (d.closed.inter (h.preimage continuous_fst)).isCompact.image continuous_snd

/-- Every member is compact. -/
theorem compact_member (d : Family X V) (u : V) : IsCompact (d.D u) := by
  rw [← d.singleton]
  exact d.compact isClosed_singleton

/-- The vertices in a closed set meeting a compact set form a closed set. -/
theorem closed_hits (d : Family X V) (ha : IsClosed A) (hk : IsClosed K) :
    IsClosed (d.hits A K) := by
  let U := {p : V × X | p.2 ∈ d.D p.1}
  have he : d.hits A K = Prod.fst '' (U ∩ (A ×ˢ K)) := by
    ext u
    constructor
    · rintro ⟨hu, z, hzu, hzk⟩
      exact ⟨(u, z), ⟨hzu, hu, hzk⟩, rfl⟩
    · rintro ⟨p, ⟨h, h'⟩, rfl⟩
      exact ⟨h'.1, p.2, h, h'.2⟩
  rw [he]
  exact ((d.closed.inter (ha.prod hk)).isCompact.image continuous_fst).isClosed

omit [CompactSpace X] [CompactSpace V] [T2Space V] in
/-- A compact set of vertices represents all components meeting a prescribed
connected subset, and their union is connected when they cover it. -/
theorem connected_hits (d : Family X V) (hk : IsConnected K) (hs : K ⊆ d.body A) :
    IsConnected (d.body (d.hits A K)) := by
  have hsub : K ⊆ d.body (d.hits A K) := by
    intro z hz
    obtain ⟨v, hv, hvz⟩ := mem.mp (hs hz)
    exact mem.mpr ⟨v, ⟨hv, z, hvz, hz⟩, hvz⟩
  refine ⟨hk.nonempty.mono hsub, ?_⟩
  apply isPreconnected_of_forall_pair
  intro x hx y hy
  obtain ⟨v, hv, hvx⟩ := mem.mp hx
  obtain ⟨w, hw, hwy⟩ := mem.mp hy
  have hv' := IsConnected.union hv.2 (d.conn v) hk
  have hw' := IsConnected.union hw.2 (d.conn w) hk
  obtain ⟨z, hz⟩ := hk.nonempty
  exact ⟨(d.D v ∪ K) ∪ (d.D w ∪ K),
    union_subset (union_subset (subset hv) hsub) (union_subset (subset hw) hsub),
    .inl (.inl hvx), .inr (.inl hwy),
    IsPreconnected.union z (.inr hz) (.inr hz) hv'.isPreconnected hw'.isPreconnected⟩

variable [TotallySeparatedSpace V]

private theorem unique_member (hX : HereditarilyUnicoherentSpace X)
    (hb : IsClosed B) (hc : IsConnected (d.body B)) (hv : v ∉ B)
    {a b : V} (ha : a ∈ B) (hb' : b ∈ B) (ha' : (d.D v ∩ d.D a).Nonempty)
    (hb'' : (d.D v ∩ d.D b).Nonempty) : a = b := by
  by_contra hn
  obtain ⟨U, hu, hau, hbu⟩ := exists_isClopen_of_totally_separated hn
  obtain ⟨x, hx, hxa⟩ := ha'
  obtain ⟨y, hy, hyb⟩ := hb''
  have h := hX _ _ (d.compact_member v) (d.conn v).isPreconnected (d.compact hb)
    hc.isPreconnected
  have hsub : d.D v ∩ d.body B ⊆ d.body (B ∩ U) ∪ d.body (B \ U) := by
    rintro z ⟨_, hz⟩
    obtain ⟨w, hw, hwz⟩ := mem.mp hz
    by_cases e : w ∈ U
    · exact .inl (mem.mpr ⟨w, ⟨hw, e⟩, hwz⟩)
    · exact .inr (mem.mpr ⟨w, ⟨hw, e⟩, hwz⟩)
  obtain ⟨z, ⟨hz, _⟩, hzu, hzv⟩ := isPreconnected_closed_iff.mp h _ _
    (d.compact (hb.inter hu.isClosed)).isClosed (d.compact (hb.sdiff hu.isOpen)).isClosed hsub
    ⟨x, ⟨hx, subset ha hxa⟩, mem.mpr ⟨a, ⟨ha, hau⟩, hxa⟩⟩
    ⟨y, ⟨hy, subset hb' hyb⟩, mem.mpr ⟨b, ⟨hb', hbu⟩, hyb⟩⟩
  obtain ⟨i, hi, hzi⟩ := mem.mp hzu
  obtain ⟨j, hj, hzj⟩ := mem.mp hzv
  have e := d.order z v i j hz hzi hzj (fun e ↦ hv (e.symm ▸ hi.1))
    (fun e ↦ hv (e.symm ▸ hj.1))
  exact hj.2 (e ▸ hi.2)

/-- If a finite union and a closed union are connected and share an index,
their intersection is precisely the union of the common members. -/
theorem inter_body (hX : HereditarilyUnicoherentSpace X) (ha : A.Finite)
    (hb : IsClosed B) (hca : IsConnected (d.body A)) (hcb : IsConnected (d.body B))
    (hne : (A ∩ B).Nonempty) : d.body A ∩ d.body B = d.body (A ∩ B) := by
  refine Subset.antisymm ?_ (subset_inter (mono inter_subset_left) (mono inter_subset_right))
  rintro x ⟨hx, hy⟩
  obtain ⟨v, hva, hvx⟩ := mem.mp hx
  obtain ⟨w, hwb, hwx⟩ := mem.mp hy
  by_cases hvb : v ∈ B
  · exact mem.mpr ⟨v, ⟨hva, hvb⟩, hvx⟩
  by_cases hwa : w ∈ A
  · exact mem.mpr ⟨w, ⟨hwa, hwb⟩, hwx⟩
  obtain ⟨u, hua, hub⟩ := hne
  have huv : u ≠ v := fun e ↦ hvb (e ▸ hub)
  let L := d.body (A \ {v})
  have hl : IsClosed L := (d.compact (ha.subset sdiff_subset).isClosed).isClosed
  have hsub : d.body A ∩ d.body B ⊆ d.D v ∪ L := by
    intro z hz
    obtain ⟨i, hi, hiz⟩ := mem.mp hz.1
    by_cases he : i = v
    · exact .inl (he ▸ hiz)
    · exact .inr (mem.mpr ⟨i, ⟨hi, he⟩, hiz⟩)
  obtain ⟨y, huy⟩ := (d.conn u).nonempty
  have hc := hX _ _ (d.compact ha.isClosed) hca.isPreconnected (d.compact hb)
    hcb.isPreconnected
  obtain ⟨z, ⟨_, hz⟩, hzv, hzl⟩ := isPreconnected_closed_iff.mp hc _ _
    (d.compact_member v).isClosed hl hsub
    ⟨x, ⟨subset hva hvx, subset hwb hwx⟩, hvx⟩
    ⟨y, ⟨subset hua huy, subset hub huy⟩, mem.mpr ⟨u, ⟨hua, huv⟩, huy⟩⟩
  obtain ⟨i, hi, hzi⟩ := mem.mp hzl
  obtain ⟨j, hj, hzj⟩ := mem.mp hz
  have hjw := unique_member hX hb hcb hvb hj hwb ⟨z, hzv, hzj⟩ ⟨x, hvx, hwx⟩
  subst j
  have hiw := d.order z v i w hzv hzi hzj (Ne.symm hi.2) (fun e ↦ hvb (e.symm ▸ hwb))
  exact (hwa (hiw ▸ hi.1)).elim

/-- The compact contact graph associated with the family. -/
def graph (d : Family X V) (o : V) : RootedGraph V where
  root := o
  adj v w := (d.D v ∩ d.D w).Nonempty
  ancestor := d.required o
  minimal := by
    intro v hv
    exact hv {o} (finite_singleton o) (by rw [singleton]; exact d.conn o) rfl rfl
  closed := by
    let S := {p : (V × V) × X | p.2 ∈ d.D p.1.1 ∧ p.2 ∈ d.D p.1.2}
    have hs : IsClosed S :=
      (d.closed.preimage (continuous_fst.fst.prodMk continuous_snd)).inter
        (d.closed.preimage (continuous_fst.snd.prodMk continuous_snd))
    have he : {z : V × V | (d.D z.1 ∩ d.D z.2).Nonempty} = Prod.fst '' S := by
      ext z
      exact ⟨fun ⟨x, hx⟩ ↦ ⟨(z, x), hx, rfl⟩, by rintro ⟨p, hp, rfl⟩; exact ⟨p.2, hp⟩⟩
    rw [he]
    exact (hs.isCompact.image continuous_fst).isClosed

omit [TotallySeparatedSpace V] [T2Space V] [CompactSpace V] [CompactSpace X] in
/-- Finitely many members join any two vertices. -/
theorem finite_connection (d : Family X V) (hX : Dendroids.Dendroid X) (v w : V) :
    ∃ A : Set V, A.Finite ∧ IsConnected (d.body A) ∧ v ∈ A ∧ w ∈ A := by
  obtain ⟨x, hx⟩ := (d.conn v).nonempty
  obtain ⟨y, hy⟩ := (d.conn w).nonempty
  have h : Joined x y := by
    by_cases e : x = y
    · exact e ▸ Joined.refl x
    obtain ⟨p, _⟩ := hX.2.1.exists_arc x y e
    exact ⟨p⟩
  obtain ⟨p⟩ := h
  obtain ⟨A, ha, hsub⟩ := d.arcs p p.continuous
  let B := insert v (insert w A)
  have hb : range p ⊆ d.body B :=
    hsub.trans (mono ((subset_insert _ _).trans (subset_insert _ _)))
  exact ⟨d.hits B (range p), ((ha.insert w).insert v).subset (fun _ h ↦ h.1),
    d.connected_hits (isConnected_range p.continuous) hb,
    ⟨mem_insert _ _, x, hx, p.source_mem_range⟩,
    ⟨mem_insert_of_mem _ (mem_insert _ _), y, hy, p.target_mem_range⟩⟩

variable {o : V}

omit [TotallySeparatedSpace V] in
/-- A connected finite union supports a walk between any two of its vertices. -/
theorem walk_of_connected (ha : A.Finite) (hc : IsConnected (d.body A)) (hv : v ∈ A)
    (hw : w ∈ A) (o : V) :
    ∃ n p, (d.graph o).Walk v n p ∧ p n = w ∧ ∀ i ≤ n, p i ∈ A := by
  let R := {u | ∃ n p, (d.graph o).Walk v n p ∧ p n = u ∧ ∀ i ≤ n, p i ∈ A}
  have hvr : v ∈ R := ⟨0, fun _ ↦ v, ⟨rfl, by simp⟩, rfl, fun _ _ ↦ hv⟩
  change w ∈ R
  by_contra hn
  obtain ⟨x, hx⟩ := (d.conn v).nonempty
  obtain ⟨y, hy⟩ := (d.conn w).nonempty
  have hsub : d.body A ⊆ d.body (A ∩ R) ∪ d.body (A \ R) := by
    intro z hz
    obtain ⟨u, hu, huz⟩ := mem.mp hz
    by_cases hr : u ∈ R
    · exact .inl (mem.mpr ⟨u, ⟨hu, hr⟩, huz⟩)
    · exact .inr (mem.mpr ⟨u, ⟨hu, hr⟩, huz⟩)
  obtain ⟨z, _, h₁, h₂⟩ := isPreconnected_closed_iff.mp hc.isPreconnected _ _
    (d.compact (ha.subset inter_subset_left).isClosed).isClosed
    (d.compact (ha.subset sdiff_subset).isClosed).isClosed hsub
    ⟨x, subset hv hx, mem.mpr ⟨v, ⟨hv, hvr⟩, hx⟩⟩
    ⟨y, subset hw hy, mem.mpr ⟨w, ⟨hw, hn⟩, hy⟩⟩
  obtain ⟨a, ⟨_, n, p, hp, he, hpa⟩, hza⟩ := mem.mp h₁
  obtain ⟨b, ⟨hb, hbr⟩, hzb⟩ := mem.mp h₂
  have hadj : (d.graph o).adj (p n) b := by rw [he]; exact ⟨z, hza, hzb⟩
  refine hbr ⟨_, _, hp.snoc hadj, Function.update_self _ _ _, ?_⟩
  intro i hi
  by_cases e : i = n+1
  · rwa [e, Function.update_self]
  rw [Function.update_of_ne e]
  exact hpa _ (by omega)

omit [TotallySeparatedSpace V] in
/-- The finite set of vertices of any walk represents a connected set. -/
theorem connected_walk {n : ℕ} {p : ℕ → V} (hp : (d.graph o).Walk v n p) :
    IsConnected (d.body (p '' Iic n)) := by
  have he : d.body (p '' Iic n) = ⋃ i ∈ Iic n, d.D (p i) := by
    ext z
    simp only [body, mem_image, mem_Iic, iUnion_exists, biUnion_and', iUnion_iUnion_eq_right,
        mem_iUnion, exists_prop]
  rw [he]
  exact IsConnected.biUnion_of_chain nonempty_Iic ordConnected_Iic
    (fun _ _ ↦ d.conn _) (fun i _ hi ↦ hp.2 i hi)

/-- Root paths of the contact graph satisfy the intrinsic tree conditions. -/
theorem paths (d : Family X V) (hX : Dendroids.Dendroid X) (o : V) : (d.graph o).Paths := by
  constructor
  · intro x
    obtain ⟨A, ha, hc, ho, hx⟩ := d.finite_connection hX o x
    obtain ⟨n, p, hp, he, _⟩ := walk_of_connected ha hc ho hx o
    exact ⟨n, p, hp, he⟩
  · intro x y
    constructor
    · intro h n p hp he
      obtain ⟨i, hi, hiy⟩ := h (p '' Iic n) ((finite_Iic n).image p)
        (connected_walk hp) ⟨0, Nat.zero_le _, hp.1⟩ ⟨n, self_mem_Iic, he⟩
      exact ⟨i, hi, hiy⟩
    · intro h A ha hc ho hx
      obtain ⟨n, p, hp, he, hs⟩ := walk_of_connected ha hc ho hx o
      obtain ⟨i, hi, rfl⟩ := h n p hp he
      exact hs i hi
  · intro x y hxy
    change d.required o x y ∨ d.required o y x
    by_contra hn
    rw [not_or] at hn
    obtain ⟨h₁, h₂⟩ := hn
    unfold required at h₁ h₂
    push Not at h₁ h₂
    obtain ⟨A, ha, hca, hoa, hya, hxa⟩ := h₁
    obtain ⟨B, hb, hcb, hob, hxb, hyb⟩ := h₂
    obtain ⟨z, hzx, hzy⟩ := hxy
    have hz : z ∈ d.body A ∩ d.body B := ⟨subset hya hzy, subset hxb hzx⟩
    rw [inter_body (hereditary hX) ha hb.isClosed hca hcb ⟨o, hoa, hob⟩] at hz
    obtain ⟨u, hu, hzu⟩ := mem.mp hz
    have h := d.order z u x y hzu hzx hzy
      (fun e ↦ hxa (e ▸ hu.1)) (fun e ↦ hyb (e ▸ hu.2))
    exact hxa (h.symm ▸ hya)

end Family
end TopologyByExample.DendroidTrees

end
