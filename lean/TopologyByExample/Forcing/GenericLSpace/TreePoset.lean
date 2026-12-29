/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.GenericLSpace.FiniteTrees
public import TopologyByExample.Forcing.Model.Naturals
public import TopologyByExample.Forcing.Poset.Basic
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.SubOstaszewski.Internal

/-!
# The poset of finite trees with active nodes

In a transitive model the finite trees with levels in `ω₁` which have a node at level `0` form a
poset, where a smaller condition has to be an extension in the sense of `FiniteTrees.Ext`. We
describe the poset by relations between nodes, so that the constructions of finite trees apply.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GenericLSpace

open TransitiveModel FiniteTrees

variable (V : Set ZFSet.{u}) [TransitiveModel V]

/-- The countable ordinals of a model. -/
def Lev : Type (u + 1) := Set.Iio (aleph1In V).rank

noncomputable instance : LinearOrder (Lev V) :=
  inferInstanceAs (LinearOrder (Set.Iio (aleph1In V).rank))

variable {V}

/-- The set given by a countable ordinal. -/
noncomputable def lev (d : Lev V) : ZFSet.{u} := d.val.toZFSet

theorem rank_toZFSet : (aleph1In V).rank.toZFSet = aleph1In V :=
  (isOrdinal_aleph1In (M := V)).toZFSet_rank_eq

theorem lev_mem (d : Lev V) : lev d ∈ aleph1In V := by
  rw [← rank_toZFSet]
  exact Ordinal.toZFSet_mem_toZFSet_iff.mpr d.property

theorem exists_lev {x : ZFSet.{u}} (hx : x ∈ aleph1In V) : ∃ d : Lev V, lev d = x := by
  rw [← rank_toZFSet] at hx
  obtain ⟨d, hd, rfl⟩ := SubOstaszewski.exists_toZFSet_eq hx
  exact ⟨⟨d, hd⟩, rfl⟩

theorem lev_mem_lev {d e : Lev V} : lev d ∈ lev e ↔ d < e := by
  unfold lev
  exact Ordinal.toZFSet_mem_toZFSet_iff

theorem lev_inj {d e : Lev V} : lev d = lev e ↔ d = e :=
  ⟨fun h ↦ Subtype.ext (Ordinal.toZFSet_injective h), fun h ↦ h ▸ rfl⟩

attribute [local irreducible] lev Lev

theorem ball_lev {φ : ZFSet.{u} → Prop} :
    (∀ x ∈ aleph1In V, φ x) ↔ ∀ d : Lev V, φ (lev d) := by
  refine ⟨fun h d ↦ h _ (lev_mem d), fun h x hx ↦ ?_⟩
  obtain ⟨d, rfl⟩ := exists_lev hx
  exact h d

theorem bex_lev {φ : ZFSet.{u} → Prop} :
    (∃ x ∈ aleph1In V, φ x) ↔ ∃ d : Lev V, φ (lev d) := by
  refine ⟨fun ⟨x, hx, h⟩ ↦ ?_, fun ⟨d, h⟩ ↦ ⟨_, lev_mem d, h⟩⟩
  obtain ⟨d, rfl⟩ := exists_lev hx
  exact ⟨d, h⟩

/-- The set given by a node. -/
noncomputable def code (u : Lev V × ℕ) : ZFSet.{u} := ZFSet.pair (lev u.1) (zfNat u.2)

theorem code_inj {u v : Lev V × ℕ} : code u = code v ↔ u = v := by
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ rfl⟩
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
  exact Prod.ext (lev_inj.mp h1) (zfNat_injective h2)

variable (V) in
/-- The set of all nodes. -/
@[expose] noncomputable def nodes : ZFSet.{u} := ZFSet.prod (aleph1In V) ZFSet.omega

theorem code_eq {d : Lev V} {n : ℕ} : code (d, n) = ZFSet.pair (lev d) (zfNat n) := by
  unfold code
  rfl

theorem nodes_mem : nodes V ∈ V := prod_mem aleph1In_mem omega_mem

theorem code_mem (u : Lev V × ℕ) : code u ∈ nodes V :=
  ZFSet.pair_mem_prod.mpr ⟨lev_mem _, zfNat_mem_omega _⟩

theorem exists_code {x : ZFSet.{u}} (hx : x ∈ nodes V) : ∃ u : Lev V × ℕ, code u = x := by
  obtain ⟨a, ha, k, hk, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨d, rfl⟩ := exists_lev ha
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  exact ⟨(d, n), rfl⟩

attribute [local irreducible] code

/-- The relation between nodes given by a set. -/
@[expose] def Rel (x : ZFSet.{u}) (u v : Lev V × ℕ) : Prop := ZFSet.pair (code u) (code v) ∈ x

variable (V) in
/-- The finite sets of pairs of nodes. -/
@[expose] noncomputable def finRels : ZFSet.{u} :=
  finSubsetsIn V (ZFSet.prod (nodes V) (nodes V))

theorem finRels_mem : finRels V ∈ V := finSubsetsIn_mem (prod_mem nodes_mem nodes_mem)

theorem mem_finRels {x : ZFSet.{u}} : x ∈ finRels V ↔
    x ⊆ ZFSet.prod (nodes V) (nodes V) ∧ {z | z ∈ x}.Finite :=
  mem_finSubsetsIn_iff (prod_mem nodes_mem nodes_mem)

theorem rel_subset {x y : ZFSet.{u}} (hx : x ⊆ ZFSet.prod (nodes V) (nodes V)) :
    x ⊆ y ↔ ∀ {u v : Lev V × ℕ}, Rel x u v → Rel y u v := by
  refine ⟨fun h _ _ hr ↦ h hr, fun h z hz ↦ ?_⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hx hz)
  obtain ⟨u, rfl⟩ := exists_code ha
  obtain ⟨v, rfl⟩ := exists_code hb
  exact h hz

/-- Each finite relation between nodes is given by a set of the model. -/
theorem exists_finRel {q : Lev V × ℕ → Lev V × ℕ → Prop}
    (hq : {z : (Lev V × ℕ) × (Lev V × ℕ) | q z.1 z.2}.Finite) :
    ∃ x ∈ finRels V, Rel x = q := by
  obtain ⟨x, -, hx⟩ := PartitionForcing.finite_mem (V := V)
    (hq.image fun z ↦ ZFSet.pair (code z.1) (code z.2)) (by
      rintro _ ⟨z, -, rfl⟩
      exact trans (prod_mem nodes_mem nodes_mem)
        (ZFSet.pair_mem_prod.mpr ⟨code_mem z.1, code_mem z.2⟩))
  refine ⟨x, mem_finRels.mpr ⟨fun z hz ↦ ?_, ?_⟩, ?_⟩
  · obtain ⟨z, -, rfl⟩ := (hx z).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨code_mem z.1, code_mem z.2⟩
  · exact (hq.image fun z ↦ ZFSet.pair (code z.1) (code z.2)).subset fun z hz ↦ (hx z).mp hz
  · funext u v
    refine propext ((hx _).trans ⟨?_, fun h ↦ ⟨(u, v), h, rfl⟩⟩)
    rintro ⟨z, hz, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
    rw [← code_inj.mp h1, ← code_inj.mp h2]
    exact hz

theorem finite_rel {x : ZFSet.{u}} (hx : x ∈ finRels V) :
    {z : (Lev V × ℕ) × (Lev V × ℕ) | Rel x z.1 z.2}.Finite := by
  refine (mem_finRels.mp hx).2.preimage 
    (f := fun z : (Lev V × ℕ) × (Lev V × ℕ) ↦ ZFSet.pair (code z.1) (code z.2))
    fun a _ b _ h ↦ ?_
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
  exact Prod.ext (code_inj.mp h1) (code_inj.mp h2)

/-! ### Definability -/

/-- The set of the numbers of active nodes. -/
@[expose] noncomputable def acts : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ n, Act n ∧ x = zfNat n) ZFSet.omega

/-- The set of the pairs of numbers of twins. -/
@[expose] noncomputable def twins : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n m, rep n = rep m ∧ z = ZFSet.pair (zfNat n) (zfNat m))
    (ZFSet.prod ZFSet.omega ZFSet.omega)

theorem zfNat_mem_acts {n : ℕ} : zfNat.{u} n ∈ acts ↔ Act n := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, m, hm, h⟩ ↦ zfNat_injective h ▸ hm, fun h ↦
    ⟨zfNat_mem_omega n, n, h, rfl⟩⟩

theorem mem_twins {n m : ℕ} : ZFSet.pair (zfNat.{u} n) (zfNat m) ∈ twins ↔ rep n = rep m := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, a, b, hm, h⟩ ↦ ?_, fun h ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega m⟩, n, m, h, rfl⟩⟩
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
  rwa [zfNat_injective h1, zfNat_injective h2]

theorem acts_mem : (acts : ZFSet.{u}) ∈ V := by
  obtain ⟨φ, hφ, h⟩ := CreatureQSet.exists_graph_of_primrec (V := V) (f := fun n _ ↦ n % 3)
    (Primrec.nat_mod.comp Primrec.fst (Primrec.const 3))
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hs := sep_mem_of_definable (M := V)
    (P := fun x ↦ ZFSet.pair (ZFSet.pair x (zfNat 0)) (zfNat 1) ∈ φ) (by zfdef)
    (omega_mem (M := V))
  convert hs using 1
  refine ZFSet.ext fun x ↦ ?_
  constructor <;> intro hx <;> obtain ⟨hx, h'⟩ := ZFSet.mem_sep.mp hx <;>
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
  · exact ZFSet.mem_sep.mpr ⟨hx, (h _ _ _).mpr (zfNat_mem_acts.mp
      (ZFSet.mem_sep.mpr ⟨hx, h'⟩)).symm⟩
  · exact zfNat_mem_acts.mpr ((h _ _ _).mp h').symm

theorem twins_mem : (twins : ZFSet.{u}) ∈ V := by
  obtain ⟨φ, hφ, h⟩ := CreatureQSet.exists_graph_of_primrec (V := V) (f := fun n _ ↦ rep n)
    ((Primrec.ite (Primrec.eq.comp (Primrec.nat_mod.comp Primrec.id (Primrec.const 3))
      (Primrec.const 1)) (Primrec.nat_sub.comp Primrec.id (Primrec.const 1)) Primrec.id).comp
        Primrec.fst)
  have hω := omega_mem (M := V)
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have hs := sep_mem_of_definable (M := V)
    (P := fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, z = ZFSet.pair n m ∧
      ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n (zfNat 0)) k ∈ φ ∧
        ZFSet.pair (ZFSet.pair m (zfNat 0)) k ∈ φ) (by zfdef) (prod_mem hω hω)
  convert hs using 1
  refine ZFSet.ext fun z ↦ ?_
  constructor <;> intro hz <;> obtain ⟨hz, h'⟩ := ZFSet.mem_sep.mp hz
  · obtain ⟨n, m, hnm, rfl⟩ := h'
    exact ZFSet.mem_sep.mpr ⟨hz, _, zfNat_mem_omega n, _, zfNat_mem_omega m, rfl, _,
      zfNat_mem_omega (rep n), (h _ _ _).mpr rfl, (h _ _ _).mpr hnm⟩
  · obtain ⟨n, hn, m, hm, rfl, k, hk, h1, h2⟩ := h'
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact mem_twins.mpr (((h _ _ _).mp h1).symm.trans ((h _ _ _).mp h2))

/-- The node `(d, n)` belongs to `x`. -/
@[expose] def NodeIn (x d n : ZFSet.{u}) : Prop :=
  ZFSet.pair (ZFSet.pair d n) (ZFSet.pair d n) ∈ x

/-- The node `(e, m)` is `(d, n)` or a predecessor of it. -/
@[expose] def LinkIn (x d n e m : ZFSet.{u}) : Prop :=
  ZFSet.pair (ZFSet.pair d n) (ZFSet.pair e m) ∈ x

theorem linkIn_iff {x : ZFSet.{u}} {d e : Lev V} {n m : ℕ} :
    LinkIn x (lev d) (zfNat n) (lev e) (zfNat m) ↔ Rel x (d, n) (e, m) := by
  rw [LinkIn, Rel, code_eq, code_eq]

theorem nodeIn_iff {x : ZFSet.{u}} {d : Lev V} {n : ℕ} :
    NodeIn x (lev d) (zfNat n) ↔ Rel x (d, n) (d, n) := by
  rw [NodeIn, Rel, code_eq]

/-- The conditions on a tree in a form for the model. -/
private def TreeIn (V : Set ZFSet.{u}) [TransitiveModel V] (x : ZFSet.{u}) : Prop :=
  (∀ d ∈ aleph1In V, ∀ n ∈ ZFSet.omega, ∀ e ∈ aleph1In V, ∀ m ∈ ZFSet.omega, LinkIn x d n e m →
    NodeIn x d n ∧ NodeIn x e m ∧ (d = e ∧ n = m ∨ e ∈ d) ∧
      (∀ a ∈ aleph1In V, ∀ k ∈ ZFSet.omega, LinkIn x e m a k → LinkIn x d n a k) ∧
      (∀ k ∈ ZFSet.omega, LinkIn x d n e k → m = k) ∧
      ∀ k ∈ ZFSet.omega, ZFSet.pair n k ∈ twins → NodeIn x d k ∧ (e ∈ d → LinkIn x d k e m)) ∧
  (∀ d ∈ aleph1In V, ∀ n ∈ ZFSet.omega, NodeIn x d n →
    (∀ e ∈ d, ∀ k ∈ ZFSet.omega, NodeIn x e k → ∃ m ∈ ZFSet.omega, LinkIn x d n e m) ∧
      ∃ m ∈ acts, NodeIn x d m)

private theorem definable_treeIn : Definable1 V (TreeIn V) := by
  have h1 := aleph1In_mem (M := V)
  have h2 := acts_mem (V := V)
  have h3 := twins_mem (V := V)
  unfold TreeIn LinkIn NodeIn
  zfdef

theorem ball_acts {φ : ZFSet.{u} → Prop} : (∀ x ∈ acts, φ x) ↔ ∀ n : ℕ, Act n → φ (zfNat n) := by
  refine ⟨fun h n hn ↦ h _ (zfNat_mem_acts.mpr hn), fun h x hx ↦ ?_⟩
  obtain ⟨-, n, hn, rfl⟩ := ZFSet.mem_sep.mp hx
  exact h n hn

theorem bex_acts {φ : ZFSet.{u} → Prop} : (∃ x ∈ acts, φ x) ↔ ∃ n : ℕ, Act n ∧ φ (zfNat n) := by
  refine ⟨fun ⟨x, hx, h⟩ ↦ ?_, fun ⟨n, hn, h⟩ ↦ ⟨_, zfNat_mem_acts.mpr hn, h⟩⟩
  obtain ⟨-, n, hn, rfl⟩ := ZFSet.mem_sep.mp hx
  exact ⟨n, hn, h⟩

theorem ball_below {d : Lev V} {φ : ZFSet.{u} → Prop} :
    (∀ x ∈ lev d, φ x) ↔ ∀ e : Lev V, e < d → φ (lev e) := by
  refine ⟨fun h e he ↦ h _ (lev_mem_lev.mpr he), fun h x hx ↦ ?_⟩
  obtain ⟨e, rfl⟩ := exists_lev (isOrdinal_aleph1In.isTransitive.mem_trans hx (lev_mem d))
  exact h e (lev_mem_lev.mp hx)

private theorem treeIn_iff {x : ZFSet.{u}} (hx : x ∈ finRels V) :
    TreeIn V x ↔ IsTree (Rel (V := V) x) := by
  simp only [TreeIn, ball_lev, forall_mem_omega, exists_mem_omega, bex_acts, ball_below,
    linkIn_iff, nodeIn_iff, lev_mem_lev, lev_inj, mem_twins, zfNat_injective.eq_iff]
  constructor
  · rintro ⟨h, h'⟩
    refine ⟨finite_rel hx, fun h1 ↦ (h _ _ _ _ h1).1, fun h1 ↦ (h _ _ _ _ h1).2.1,
      fun h1 ↦ (h _ _ _ _ h1).2.2.1.imp_left fun h ↦ Prod.ext h.1 h.2,
      fun h1 h2 ↦ (h _ _ _ _ h1).2.2.2.1 _ _ h2, fun h1 h2 h3 ↦ (h' _ _ h1).1 _ h3 _ h2,
      fun h1 h2 ↦ (h _ _ _ _ h1).2.2.2.2.1 _ h2,
      fun h1 h2 ↦ ((h _ _ _ _ h2).2.2.2.2.2 _ h1).1,
      fun h1 h2 h3 ↦ ((h _ _ _ _ h2).2.2.2.2.2 _ h1).2 h3, fun h1 ↦ (h' _ _ h1).2⟩
  · exact fun h ↦ ⟨fun d n e m h1 ↦ ⟨h.left h1, h.right h1, (h.lt h1).imp_left Prod.mk.inj,
      fun _ _ h2 ↦ h.trans h1 h2, fun _ h2 ↦ h.uniq h1 h2,
      fun _ h2 ↦ ⟨h.twin_node h2 (h.left h1), fun h3 ↦ h.twin h2 h1 h3⟩⟩,
      fun d n h1 ↦ ⟨fun e he k h2 ↦ h.total h1 h2 he, h.active h1⟩⟩

/-- Extensions in a form for the model. -/
private def ExtIn (V : Set ZFSet.{u}) [TransitiveModel V] (y x : ZFSet.{u}) : Prop :=
  x ⊆ y ∧ ∀ d ∈ aleph1In V, ∀ n ∈ acts, NodeIn y d n → (∃ k ∈ ZFSet.omega, NodeIn x d k) →
    ∃ m ∈ acts, NodeIn x d m ∧ ∀ e ∈ d, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
      (∃ k ∈ ZFSet.omega, NodeIn x e k) → LinkIn y d n e i → LinkIn y d m e j →
        (i ∈ acts ↔ j ∈ acts)

private theorem definable_extIn : Definable2 V (ExtIn V) := by
  have h1 := aleph1In_mem (M := V)
  have h2 := acts_mem (V := V)
  unfold ExtIn LinkIn NodeIn
  zfdef

private theorem extIn_iff {x y : ZFSet.{u}} (hx : x ∈ finRels V) :
    ExtIn V y x ↔ Ext (Rel (V := V) y) (Rel x) := by
  simp only [ExtIn, ball_lev, forall_mem_omega, exists_mem_omega, bex_acts, ball_acts,
    ball_below, linkIn_iff, nodeIn_iff, zfNat_mem_acts, rel_subset (mem_finRels.mp hx).1]
  constructor
  · rintro ⟨h, h'⟩
    refine ⟨h, fun h1 h2 h3 ↦ ?_⟩
    obtain ⟨m, hm, hm', h4⟩ := h' _ _ h1 h2 h3
    exact ⟨m, hm, hm', fun h5 h6 h7 h8 ↦ h4 _ h5 _ _ h6 h7 h8⟩
  · refine fun h ↦ ⟨h.sub, fun d n h1 h2 h3 ↦ ?_⟩
    obtain ⟨m, hm, hm', h4⟩ := h.approx h1 h2 h3
    exact ⟨m, hm, hm', fun _ h5 _ _ h6 h7 h8 ↦ h4 h5 h6 h7 h8⟩

/-! ### The poset -/

variable (V) in
/-- The least level. -/
noncomputable def bot : Lev V :=
  (exists_lev (omega_subset_aleph1In (M := V) ZFSet.omega_zero)).choose

theorem lev_bot : lev (bot V) = ∅ :=
  (exists_lev (omega_subset_aleph1In (M := V) ZFSet.omega_zero)).choose_spec

theorem bot_le (d : Lev V) : bot V ≤ d := by
  by_contra! h
  exact ZFSet.notMem_empty _ (lev_bot (V := V) ▸ lev_mem_lev.mpr h)

private def oneRel (V : Set ZFSet.{u}) [TransitiveModel V] (u v : Lev V × ℕ) : Prop :=
  u = v ∧ u.1 = bot V ∧ u.2 < 2

private theorem oneRel_isTree : IsTree (oneRel V) where
  finite := finite_of_nodes (((Set.finite_le_nat 2).image fun n ↦ (bot V, n))) fun {u v} h ↦ by
    obtain ⟨rfl, h1, h2⟩ := h
    exact ⟨⟨u.2, h2.le, Prod.ext h1.symm rfl⟩, ⟨u.2, h2.le, Prod.ext h1.symm rfl⟩⟩
  left := fun h ↦ ⟨rfl, h.2⟩
  right := fun h ↦ ⟨rfl, h.1 ▸ h.2⟩
  lt := fun h ↦ .inl h.1
  trans := fun h h' ↦ ⟨h.1.trans h'.1, h.2⟩
  total := fun h h' hl ↦ ((h'.2.1.trans h.2.1.symm).not_lt hl).elim
  uniq := fun h h' ↦ (Prod.mk.inj (h.1.symm.trans h'.1)).2
  twin_node := fun {d n m} h h' ↦ ⟨rfl, h'.2.1, by
    have h1 := h'.2.2
    simp only [rep] at h h1 ⊢
    split_ifs at h <;> omega⟩
  twin := fun h h' hl ↦ (hl.ne (congrArg Prod.fst h'.1).symm).elim
  active := fun h ↦ ⟨1, rfl, rfl, h.2.1, by simp⟩

private noncomputable def oneSet (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  (exists_finRel (V := V) oneRel_isTree.finite).choose

private theorem oneSet_mem : oneSet V ∈ finRels V :=
  (exists_finRel (V := V) oneRel_isTree.finite).choose_spec.1

private theorem rel_oneSet : Rel (oneSet V) = oneRel V :=
  (exists_finRel (V := V) oneRel_isTree.finite).choose_spec.2

/-- The set of conditions. -/
private noncomputable def treeConds (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ TreeIn V x ∧ ZFSet.pair (code (bot V, 0)) (code (bot V, 0)) ∈ x) (finRels V)

private theorem mem_treeConds {x : ZFSet.{u}} : x ∈ treeConds V ↔
    x ∈ finRels V ∧ IsTree (Rel (V := V) x) ∧ Rel x (bot V, 0) (bot V, 0) := by
  refine ZFSet.mem_sep.trans (and_congr_right fun hx ↦ ?_)
  rw [treeIn_iff hx]
  rfl

variable (V) in
/-- The poset of finite trees with active nodes. -/
noncomputable def treePoset : ForcingPoset V where
  P := treeConds V
  le := ZFSet.pairSep (ExtIn V) (treeConds V) (treeConds V)
  one := oneSet V
  P_mem := by
    have h := trans nodes_mem (code_mem (V := V) (bot V, 0))
    exact sep_mem_of_definable (by zfdef [definable_treeIn (V := V)]) finRels_mem
  le_mem := by
    have h := trans nodes_mem (code_mem (V := V) (bot V, 0))
    have h' : treeConds V ∈ V :=
      sep_mem_of_definable (by zfdef [definable_treeIn (V := V)]) finRels_mem
    exact pairSep_mem definable_extIn h' h'
  one_mem := trans finRels_mem oneSet_mem
  one_mem_P := mem_treeConds.mpr ⟨oneSet_mem, by rw [rel_oneSet]; exact oneRel_isTree, by
    rw [rel_oneSet]; exact ⟨rfl, rfl, by simp⟩⟩
  le_subset := fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  le_refl := fun x hx ↦ by
    have h := mem_treeConds.mp hx
    exact ZFSet.mem_pairSep.mpr ⟨x, hx, x, hx, rfl, (extIn_iff h.1).mpr (.refl h.2.1)⟩
  le_trans := fun x y z h h' ↦ by
    obtain ⟨_, hx, _, hy, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, -, _, hz, he, h'⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hx' := mem_treeConds.mp hx
    have hy' := mem_treeConds.mp hy
    have hz' := mem_treeConds.mp hz
    exact ZFSet.mem_pairSep.mpr ⟨_, hx, _, hz, rfl, (extIn_iff hz'.1).mpr
      (((extIn_iff hy'.1).mp h).trans hx'.2.1 hy'.2.1 ((extIn_iff hz'.1).mp h'))⟩
  le_one := fun x hx ↦ by
    have hx' := mem_treeConds.mp hx
    have hone := mem_treeConds (V := V).mpr ⟨oneSet_mem, by rw [rel_oneSet]; exact oneRel_isTree, by
      rw [rel_oneSet]; exact ⟨rfl, rfl, by simp⟩⟩
    refine ZFSet.mem_pairSep.mpr ⟨x, hx, _, hone, rfl, (extIn_iff oneSet_mem).mpr ?_⟩
    rw [rel_oneSet]
    refine ⟨fun {u v} h ↦ ?_, fun {d n} hn h ⟨k, hk⟩ ↦ ⟨1, rfl, ⟨rfl, hk.2.1, by simp⟩,
      fun he _ _ _ ↦ ?_⟩⟩
    · obtain ⟨rfl, h1, h2⟩ := h
      obtain ⟨d, n⟩ := u
      obtain rfl : d = bot V := h1
      refine hx'.2.1.twin_node (n := 0) ?_ hx'.2.2
      have h2 : n < 2 := h2
      simp only [rep]
      split_ifs <;> omega
    · obtain rfl : d = bot V := hk.2.1
      exact ((bot_le _).not_gt he).elim

theorem mem_treePoset {x : ZFSet.{u}} : x ∈ (treePoset V).P ↔
    x ∈ finRels V ∧ IsTree (Rel (V := V) x) ∧ Rel x (bot V, 0) (bot V, 0) := mem_treeConds

theorem treePoset_le {x y : ZFSet.{u}} : (treePoset V).Le y x ↔
    y ∈ (treePoset V).P ∧ x ∈ (treePoset V).P ∧ Ext (Rel (V := V) y) (Rel x) := by
  constructor
  · intro h
    obtain ⟨_, hx, _, hy, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hx, hy, (extIn_iff (mem_treeConds.mp hy).1).mp h⟩
  · exact fun ⟨hy, hx, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hy, _, hx, rfl,
      (extIn_iff (mem_treeConds.mp hx).1).mpr h⟩

/-- An extension of a condition by a finite tree is given by a condition. -/
theorem exists_le {x : ZFSet.{u}} (hx : x ∈ (treePoset V).P) {q : Lev V × ℕ → Lev V × ℕ → Prop}
    (hq : IsTree q) (h : Ext q (Rel x)) : ∃ y, (treePoset V).Le y x ∧ Rel y = q := by
  obtain ⟨y, hy, rfl⟩ := exists_finRel hq.finite
  exact ⟨y, treePoset_le.mpr ⟨mem_treePoset.mpr ⟨hy, hq, h.sub (mem_treePoset.mp hx).2.2⟩, hx, h⟩,
    rfl⟩

/-- The conditions are finite trees. -/
theorem isTree {x : ZFSet.{u}} (hx : x ∈ (treePoset V).P) : IsTree (Rel (V := V) x) :=
  (mem_treePoset.mp hx).2.1

theorem isLevel_bot {x : ZFSet.{u}} (hx : x ∈ (treePoset V).P) : IsLevel (Rel (V := V) x) (bot V) :=
  ⟨0, (mem_treePoset.mp hx).2.2⟩

/-- The same finite-tree forcing works in any larger model with the same `ω₁`. -/
theorem treePoset_lift {W : Set ZFSet.{u}} [TransitiveModel W] (h : V ⊆ W)
    (h1 : aleph1In W = aleph1In V) : treePoset W = (treePoset V).lift h := by
  have hf : finRels W = finRels V := by
    ext x
    rw [mem_finRels, mem_finRels, nodes, nodes, h1]
  have hp : treeConds W = treeConds V := by
    simp only [treeConds, hf, TreeIn, h1, code_eq, lev_bot]
  have ho {M : Set ZFSet.{u}} [TransitiveModel M] {x : ZFSet.{u}} (hx : x ∈ treeConds M) :
      oneSet M ⊆ x := by
    obtain ⟨_, _, _, _, he, hext⟩ := ZFSet.mem_pairSep.mp ((treePoset M).le_one x hx)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hext.1
  apply ForcingPoset.ext hp
  · change ZFSet.pairSep (ExtIn W) (treeConds W) (treeConds W) =
      ZFSet.pairSep (ExtIn V) (treeConds V) (treeConds V)
    have he : ExtIn W = ExtIn V := by funext x y; rw [ExtIn, ExtIn, h1]
    rw [he, hp]
  have hw : oneSet V ∈ treeConds W := by rw [hp]; exact (treePoset V).one_mem_P
  have hv : oneSet W ∈ treeConds V := by rw [← hp]; exact (treePoset W).one_mem_P
  exact ZFSet.ext fun _ ↦ ⟨fun hx ↦ ho hw hx, fun hx ↦ ho hv hx⟩

end TopologyByExample.Forcing.GenericLSpace
