/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Nodes
public import TopologyByExample.Forcing.Sequence.Subtrees
public import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Point-countable families of closed sets

A closed subset of Cantor space is coded by a set `a` of finite binary sequences closed under
initial segments: it consists of the points all of whose initial segments lie in `a`. A set `F` of
such codes is point-countable if every point lies in only countably many of the coded sets. A
perfect tree is thin for `F` if all of these sets are nowhere dense in it.

A countable union of point-countable families is point-countable, also after each family has been
cut down to a tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing

/-- The point `x` lies in the closed set coded by `a`. -/
def Branch (a x : ZFSet.{u}) : Prop := ∀ t ∈ rndBinSeqs.{u}, t ⊆ x → t ∈ a

/-- The set `a` contains no cone of the tree `S`. -/
def Sparse (a S : ZFSet.{u}) : Prop := ∀ t ∈ S, ∃ s ∈ S, t ⊆ s ∧ s ∉ a

/-- The set `e` of pairs lists the members of `F` which contain the point `x`. -/
def Lists (F x e : ZFSet.{u}) : Prop :=
  (∀ a ∈ F, Branch a x → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ e) ∧
    ∀ n ∈ ZFSet.omega.{u}, ∀ a ∈ F, ∀ b ∈ F, ZFSet.pair n a ∈ e → ZFSet.pair n b ∈ e → a = b

/-- A point-countable family of closed sets. -/
structure Rows (V : Set ZFSet.{u}) (F : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  mem : F ∈ V
  /-- Its members consist of nodes. -/
  sub : ∀ a ∈ F, a ⊆ rndBinSeqs.{u}
  /-- Its members are closed under initial segments. -/
  pre : ∀ a ∈ F, ∀ t ∈ a, ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → s ∈ a
  /-- Every point lies in countably many of the sets. -/
  count : ∀ x ∈ V, IsPoint x → ∃ e ∈ V, Lists F x e

/-- A perfect tree in which the members of `F` are nowhere dense. -/
def Thin (V : Set ZFSet.{u}) (F T : ZFSet.{u}) : Prop := IsSacksTree V T ∧ ∀ a ∈ F, Sparse a T

/-- The part `b` of `a` in the tree `T`. -/
def IsCut (b a T : ZFSet.{u}) : Prop := ∀ t ∈ rndBinSeqs.{u}, t ∈ b ↔ t ∈ a ∧ t ∈ T

/-- The set of all sets of nodes. -/
def nodeSets (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} := powersetIn V rndBinSeqs.{u}

/-- The set of all families of sets of nodes. -/
def families (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} := powersetIn V (nodeSets V)

/-- For a set `X` of pairs `(T, F)`, the family of the members of `F` cut down to `T`. -/
def cuts (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun b ↦ ∃ T ∈ nodeSets V, ∃ F ∈ families V, ZFSet.pair T F ∈ X ∧
    ∃ a ∈ F, IsCut b a T) (nodeSets V)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {F F' S T X a b t x : ZFSet.{u}}

/-- The sets of nodes form a set of the model. -/
theorem nodeSets_mem : nodeSets V ∈ V := powersetIn_mem rndBinSeqs_mem

/-- The families form a set of the model. -/
theorem families_mem : families V ∈ V := powersetIn_mem nodeSets_mem

/-- The defining property of `nodeSets`. -/
theorem mem_nodeSets : a ∈ nodeSets V ↔ a ∈ V ∧ a ⊆ rndBinSeqs.{u} := mem_powersetIn rndBinSeqs_mem

/-- The defining property of `families`. -/
theorem mem_families : F ∈ families V ↔ F ∈ V ∧ F ⊆ nodeSets V := mem_powersetIn nodeSets_mem

/-- Point-countable families are families of sets of nodes. -/
theorem Rows.mem_families (h : Rows V F) : F ∈ families V :=
  PartitionPromise.mem_families.mpr
    ⟨h.mem, fun a ha ↦ mem_nodeSets.mpr ⟨trans h.mem ha, h.sub a ha⟩⟩

/-- Lying in a coded set is definable. -/
theorem definable_branch : Definable2 V Branch := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  unfold Branch
  zfdef

/-- Being nowhere dense is definable. -/
theorem definable_sparse : Definable2 V Sparse := by
  unfold Sparse
  zfdef

/-- Listing is definable. -/
theorem definable_lists : Definable3 V Lists := by
  have h := definable_branch (V := V)
  unfold Lists
  zfdef [h]

/-- Cutting is definable. -/
theorem definable_isCut : Definable3 V IsCut := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  unfold IsCut
  zfdef

/-- Thinness is definable. -/
theorem definable_thin : Definable2 V (Thin V) := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hs := definable_sparse (V := V)
  have h : Definable2 V fun F T ↦ (T ⊆ rndBinSeqs.{u} ∧ SacksShape T) ∧ ∀ a ∈ F, Sparse a T := by
    zfdef [definable_sacksShape, hs]
  exact h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ⟨⟨hρ 1, h.1⟩, h.2⟩, fun h ↦ ⟨h.1.2, h.2⟩⟩

/-- Being a point-countable family is definable. -/
theorem definable_rows : Definable1 V (Rows V) := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have hl := definable_lists (V := V)
  have h : Definable1 V fun F ↦ (∀ a ∈ F, a ⊆ rndBinSeqs.{u}) ∧
      (∀ a ∈ F, ∀ t ∈ a, ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → s ∈ a) ∧
      ∀ x ∈ V, IsPoint x → ∃ e ∈ V, Lists F x e := by
    zfdef [hl]
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨hρ 0, h₁, h₂, h₃⟩, fun h ↦ ⟨h.sub, h.pre, h.count⟩⟩

omit [TransitiveModel V] in
/-- A subset of a nowhere dense set is nowhere dense. -/
theorem Sparse.mono (h : Sparse a S) (hb : ∀ t ∈ S, t ∈ b → t ∈ a) : Sparse b S := fun t ht ↦ by
  obtain ⟨s, hs, hts, hn⟩ := h t ht
  exact ⟨s, hs, hts, fun h ↦ hn (hb s hs h)⟩

/-- Cutting down to a tree does not change whether a set is nowhere dense in a smaller tree. -/
theorem IsCut.sparse_iff (h : IsCut b a T) (hS : S ⊆ T) (hT : T ⊆ rndBinSeqs.{u}) :
    Sparse b S ↔ Sparse a S :=
  ⟨fun hs ↦ hs.mono fun t ht hta ↦ (h t (hT (hS ht))).mpr ⟨hta, hS ht⟩,
    fun hs ↦ hs.mono fun t ht htb ↦ ((h t (hT (hS ht))).mp htb).1⟩

/-- The cone of a thin tree is thin. -/
theorem Thin.subtree (h : Thin V F T) (ht : t ∈ T) : Thin V F (subtreeAt T t) := by
  refine ⟨h.1.subtree ht, fun a ha v hv ↦ ?_⟩
  obtain ⟨hvT, hvt | htv⟩ := ZFSet.mem_sep.mp hv
  · obtain ⟨s, hs, hts, hn⟩ := h.2 a ha t ht
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inr hts⟩, fun _ h ↦ hts (hvt h), hn⟩
  · obtain ⟨s, hs, hts, hn⟩ := h.2 a ha v hvT
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inr fun _ h ↦ hts (htv h)⟩, hts, hn⟩

omit [TransitiveModel V] in
/-- A tree thin for two families is thin for their union. -/
theorem Thin.union (h : Thin V F T) (h' : Thin V F' T) : Thin V (F ∪ F') T :=
  ⟨h.1, fun a ha ↦ (ZFSet.mem_union.mp ha).elim (h.2 a) (h'.2 a)⟩

/-- Every set can be cut down to a tree. -/
theorem exists_cut (ha : a ∈ V) (hT : T ∈ V) : ∃ b ∈ nodeSets V, IsCut b a T := by
  refine ⟨ZFSet.sep (fun t ↦ t ∈ a ∧ t ∈ T) rndBinSeqs.{u}, mem_nodeSets.mpr
    ⟨sep_mem_of_definable (by zfdef) rndBinSeqs_mem, ZFSet.sep_subset⟩, fun t ht ↦ ?_⟩
  exact ZFSet.mem_sep.trans (and_iff_right ht)

/-- The members of `cuts`. -/
theorem mem_cuts : b ∈ cuts V X ↔ b ∈ nodeSets V ∧ ∃ T ∈ nodeSets V, ∃ F ∈ families V,
    ZFSet.pair T F ∈ X ∧ ∃ a ∈ F, IsCut b a T := ZFSet.mem_sep

/-- The family of cuts belongs to the model. -/
theorem cuts_mem (hX : X ∈ V) : cuts V X ∈ V := by
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have h := definable_isCut (V := V)
  exact sep_mem_of_definable (by zfdef [h]) h₁

/-- **Countable unions.** Cutting countably many point-countable families down to trees gives a
point-countable family. -/
theorem rows_cuts (hX : X ∈ V) (hc : IsCountableIn V X)
    (hr : ∀ c ∈ X, ∃ T F, c = ZFSet.pair T F ∧ Rows V F ∧ T ⊆ rndBinSeqs.{u} ∧
      ∀ t ∈ T, ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → s ∈ T) : Rows V (cuts V X) := by
  have hB := rndBinSeqs_mem (M := V)
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  refine ⟨cuts_mem hX, fun b hb ↦ (mem_nodeSets.mp (mem_cuts.mp hb).1).2,
    fun b hb t ht s hs hst ↦ ?_, fun x hx hxp ↦ ?_⟩
  · obtain ⟨hbN, T, -, F, -, hTF, a, ha, hcut⟩ := mem_cuts.mp hb
    obtain ⟨T', F', he, hF, -, hT⟩ := hr _ hTF
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hta, htT⟩ := (hcut t ((mem_nodeSets.mp hbN).2 ht)).mp ht
    exact (hcut s hs).mpr ⟨hF.pre a ha t hta s hs hst, hT t htT s hs hst⟩
  let W := powersetIn V (ZFSet.prod ZFSet.omega (nodeSets V))
  have hW : W ∈ V := powersetIn_mem (prod_mem hw h₁)
  have hl := definable_lists (V := V)
  have hd := definable_isCut (V := V)
  have hbr := definable_branch (V := V)
  obtain ⟨E, hE, hEf, hEs⟩ := exists_selector_of_definable hX hW
    (P := fun c e ↦ ∀ T ∈ nodeSets V, ∀ F ∈ families V, c = ZFSet.pair T F → Lists F x e)
    (by zfdef [hl]) fun c hc ↦ by
      obtain ⟨T, F, rfl, hF, -⟩ := hr c hc
      obtain ⟨e, he, h, h'⟩ := hF.count x hx hxp
      refine ⟨ZFSet.sep (· ∈ e) (ZFSet.prod ZFSet.omega (nodeSets V)), (mem_powersetIn
        (prod_mem hw h₁)).mpr ⟨sep_mem_of_definable (by zfdef) (prod_mem hw h₁),
          ZFSet.sep_subset⟩, fun T' _ F' _ hp ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      refine ⟨fun a ha hax ↦ ?_, fun n hn a ha b hb h₁ h₂ ↦
        h' n hn a ha b hb (ZFSet.mem_sep.mp h₁).2 (ZFSet.mem_sep.mp h₂).2⟩
      obtain ⟨n, hn, hna⟩ := h a ha hax
      exact ⟨n, hn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hn, mem_nodeSets.mpr ⟨trans hF.mem ha, hF.sub a ha⟩⟩, hna⟩⟩
  obtain ⟨j, hj, hjf, hji⟩ := isCountableIn_prod hX hw hc (hasInjectionIn_of_subset hw fun _ h ↦ h)
  let e := ZFSet.sep (fun z ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ nodeSets V, z = ZFSet.pair m b ∧
    ∃ T ∈ nodeSets V, ∃ F ∈ families V, ZFSet.pair T F ∈ X ∧ ∃ n ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair (ZFSet.pair T F) n) m ∈ j ∧
        ∃ e ∈ W, ZFSet.pair (ZFSet.pair T F) e ∈ E ∧
        ∃ a ∈ F, ZFSet.pair n a ∈ e ∧ IsCut b a T) (ZFSet.prod ZFSet.omega (nodeSets V))
  have hei {m b} (h : ZFSet.pair m b ∈ e) : ∃ T ∈ nodeSets V, ∃ F ∈ families V, ZFSet.pair T F ∈ X ∧
      ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair (ZFSet.pair T F) n) m ∈ j ∧ ∃ e ∈ W,
        ZFSet.pair (ZFSet.pair T F) e ∈ E ∧ ∃ a ∈ F, ZFSet.pair n a ∈ e ∧ IsCut b a T := by
    obtain ⟨-, m', -, b', -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  refine ⟨e, sep_mem_of_definable (by zfdef [hd]) (prod_mem hw h₁), fun b hb hbx ↦ ?_,
    fun m hm b hb b' hb' h h' ↦ ?_⟩
  · obtain ⟨hbN, T, hT, F, hF, hTF, a, ha, hcut⟩ := mem_cuts.mp hb
    obtain ⟨e', he', -⟩ := hEf.2 _ hTF
    have hs := hEs _ hTF T hT F hF rfl
    rw [apply_eq_of_mem (isFunction_of_isFunc hEf) he'] at hs
    obtain ⟨n, hn, hna⟩ := hs.1 a ha fun t ht htx ↦ ((hcut t ht).mp (hbx t ht htx)).1
    obtain ⟨m, hm, -⟩ := hjf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hTF, hn⟩)
    have hmw := (ZFSet.pair_mem_prod.mp (hjf.1 hm)).2
    exact ⟨m, hmw, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmw, hbN⟩, m, hmw, b, hbN, rfl, T,
      hT, F, hF, hTF, n, hn, hm, e', (ZFSet.pair_mem_prod.mp (hEf.1 he')).2, he', a, ha, hna, hcut⟩⟩
  · obtain ⟨T, hT, F, hF, hTF, n, hn, hm₁, e₁, -, he₁, a, ha, hna, hcut⟩ := hei h
    obtain ⟨T', hT', F', hF', hTF', n', hn', hm₂, e₂, -, he₂, a', ha', hna', hcut'⟩ := hei h'
    have hp := hji _ (ZFSet.pair_mem_prod.mpr ⟨hTF, hn⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hTF', hn'⟩) m hm hm₁ hm₂
    obtain ⟨hp', rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    obtain rfl := (isFunction_of_isFunc hEf).2 _ _ _ he₁ he₂
    have hs := hEs _ hTF T hT F hF rfl
    rw [apply_eq_of_mem (isFunction_of_isFunc hEf) he₁] at hs
    obtain rfl := hs.2 n hn a ha a' ha' hna hna'
    have hbs := (mem_nodeSets.mp (mem_cuts.mp hb).1).2
    have hbs' := (mem_nodeSets.mp (mem_cuts.mp hb').1).2
    exact ZFSet.ext fun t ↦ ⟨fun ht ↦ (hcut' t (hbs ht)).mpr ((hcut t (hbs ht)).mp ht),
      fun ht ↦ (hcut t (hbs' ht)).mpr ((hcut' t (hbs' ht)).mp ht)⟩

/-- The union of two point-countable families is point-countable. -/
theorem Rows.union (h : Rows V F) (h' : Rows V F') : Rows V (F ∪ F') := by
  have hB := rndBinSeqs_mem (M := V)
  have hBn : rndBinSeqs.{u} ∈ nodeSets V := mem_nodeSets.mpr ⟨hB, fun _ h ↦ h⟩
  have hX := upair_mem (pair_mem hB h.mem) (pair_mem hB h'.mem)
  have he : cuts V {ZFSet.pair rndBinSeqs.{u} F, ZFSet.pair rndBinSeqs.{u} F'} = F ∪ F' := by
    have key {a b G} (hG : Rows V G) (ha : a ∈ G) (hb : b ⊆ rndBinSeqs.{u})
        (hc : IsCut b a rndBinSeqs.{u}) : b = a := ZFSet.ext fun t ↦
      ⟨fun ht ↦ ((hc t (hb ht)).mp ht).1, fun ht ↦ (hc t (hG.sub a ha ht)).mpr
        ⟨ht, hG.sub a ha ht⟩⟩
    ext b
    rw [mem_cuts, ZFSet.mem_union]
    constructor
    · rintro ⟨hb, T, -, G, -, hp, a, ha, hc⟩
      rcases ZFSet.mem_pair.mp hp with hp | hp <;> obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      · exact .inl (key h ha (mem_nodeSets.mp hb).2 hc ▸ ha)
      · exact .inr (key h' ha (mem_nodeSets.mp hb).2 hc ▸ ha)
    · rintro (hb | hb)
      · exact ⟨mem_nodeSets.mpr ⟨trans h.mem hb, h.sub b hb⟩, _, hBn, F, h.mem_families,
          ZFSet.mem_pair.mpr (.inl rfl), b, hb, fun t ht ↦ (and_iff_left ht).symm⟩
      · exact ⟨mem_nodeSets.mpr ⟨trans h'.mem hb, h'.sub b hb⟩, _, hBn, F', h'.mem_families,
          ZFSet.mem_pair.mpr (.inr rfl), b, hb, fun t ht ↦ (and_iff_left ht).symm⟩
  rw [← he]
  refine rows_cuts hX (isCountableIn_upair (pair_mem hB h.mem) (pair_mem hB h'.mem)) fun c hc ↦ ?_
  rcases ZFSet.mem_pair.mp hc with rfl | rfl
  · exact ⟨_, _, rfl, h, fun _ h ↦ h, fun t ht s hs _ ↦ hs⟩
  · exact ⟨_, _, rfl, h', fun _ h ↦ h, fun t ht s hs _ ↦ hs⟩

/-- The empty family is point-countable. -/
theorem rows_empty : Rows V (∅ : ZFSet.{u}) :=
  ⟨empty_mem V, fun a ha ↦ (ZFSet.notMem_empty a ha).elim,
    fun a ha ↦ (ZFSet.notMem_empty a ha).elim, fun _ _ _ ↦ ⟨∅, empty_mem V,
      fun a ha ↦ (ZFSet.notMem_empty a ha).elim,
      fun _ _ a ha ↦ (ZFSet.notMem_empty a ha).elim⟩⟩

end TopologyByExample.Forcing.PartitionPromise
