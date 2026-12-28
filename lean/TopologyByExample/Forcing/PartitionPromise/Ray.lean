/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitPairs
public import TopologyByExample.Forcing.PartitionPromise.Poset
public import TopologyByExample.Forcing.Sequence.Nodes
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Conditions around a point

Below a condition `(T, F)` of a given pool we construct a decreasing sequence of conditions of the
pool whose stems converge to a point `y`. They are glued to a condition whose tree branches off `y`
infinitely often, and whose family is the union of the families of the sequence, each cut down to
its tree. Every cone of the glued condition off `y` contains a condition of the pool. The point can
be chosen outside countably many sets of the family `F`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing PPointLimit

/-- A pool `E` of conditions closed under cones, with countably many dense requirements. -/
structure Pool (V : Set ZFSet.{u}) [TransitiveModel V] (E D : ZFSet.{u}) : Prop where
  mem : E ∈ V
  req_mem : D ∈ V
  cond : ∀ r ∈ E, r ∈ (promisePoset V).P
  cone : ∀ T F, ZFSet.pair T F ∈ E → ∀ t ∈ T, ZFSet.pair (subtreeAt T t) F ∈ E
  dense : ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ E, ∃ a, ZFSet.pair n a ∈ D ∧ (promisePoset V).Le a r
  req : ∀ n a, ZFSet.pair n a ∈ D → a ∈ E

/-- A condition `(T, F)` around the point `y`. -/
structure Ray (V : Set ZFSet.{u}) [TransitiveModel V] (E D T F y : ZFSet.{u}) : Prop where
  cond : ZFSet.pair T F ∈ (promisePoset V).P
  point : IsPoint y
  branch : ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → t ∈ T
  off : ∀ u ∈ T, ¬u ⊆ y → ∃ T' ∈ nodeSets V, ∃ F' ∈ families V, ZFSet.pair T' F' ∈ E ∧ u ∈ T' ∧
    (promisePoset V).Le (ZFSet.pair T' F') (ZFSet.pair T F) ∧ ∀ v ∈ T', v ⊆ u ∨ u ⊆ v
  split : ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → ∃ u ∈ T, t ⊆ u ∧ ¬u ⊆ y
  cones : ∀ n ∈ ZFSet.omega.{u}, ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → ∃ s ∈ rndBinSeqs.{u},
    t ⊆ s ∧ s ⊆ y ∧ ∃ a ∈ E, ZFSet.pair n a ∈ D ∧
      (promisePoset V).Le (ZFSet.pair (subtreeAt T s) F) a

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E D F F' S T T' a e r t x y : ZFSet.{u}}

/-- The tree and the family of a condition are sets of the bounding families. -/
theorem parts_mem (h : ZFSet.pair T F ∈ (promisePoset V).P) : T ∈ nodeSets V ∧ F ∈ families V :=
  ⟨(mem_iff.mp h).2.mem_nodeSets, (mem_iff.mp h).1.mem_families⟩

/-- One step in the construction of a point. -/
private def Next (V : Set ZFSet.{u}) [TransitiveModel V] (E D e j r t r' t' : ZFSet.{u}) : Prop :=
  ∃ T ∈ nodeSets V, ∃ F ∈ families V, ∃ T' ∈ nodeSets V, ∃ F' ∈ families V,
    r = ZFSet.pair T F ∧ r' = ZFSet.pair T' F' ∧ t' ∈ T' ∧ t ⊆ t' ∧
    (∃ d ∈ rndBinSeqs.{u}, d ⊆ t' ∧ ¬ d ⊆ t) ∧ (promisePoset V).Le r' r ∧
    (∀ v ∈ T', v ⊆ t' ∨ t' ⊆ v) ∧ (∃ u ∈ T, t ⊆ u ∧ ¬u ⊆ t' ∧ ¬t' ⊆ u) ∧
    (∃ a ∈ E, ZFSet.pair j a ∈ D ∧ (promisePoset V).Le r' a) ∧
    ∀ a ∈ V, ZFSet.pair j a ∈ e → t' ∉ a

private theorem exists_next (hE : Pool V E D)
    (he : ∀ n ∈ ZFSet.omega.{u}, ∀ a b, ZFSet.pair n a ∈ e → ZFSet.pair n b ∈ e → a = b)
    {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) (hr : ZFSet.pair T F ∈ E) (ht : t ∈ T)
    (hav : ∀ a, ZFSet.pair j a ∈ e → ∀ S, S ⊆ T → Thin V F S → Sparse a S) :
    ∃ r' ∈ E, ∃ t' ∈ rndBinSeqs.{u}, Next V E D e j (ZFSet.pair T F) t r' t' := by
  have hc := hE.cond _ hr
  obtain ⟨-, hT⟩ := mem_iff.mp hc
  obtain ⟨s, hs, hts, h0, h1⟩ := hT.1.exists_split ht
  have hrB := hT.1.2.1
  have hc' := hE.cone _ _ hr _ h1
  obtain ⟨a, haD, har⟩ := hE.dense j hj _ hc'
  have haE := hE.req _ _ haD
  obtain ⟨T₁, F₁, rfl⟩ := exists_pair (hE.cond a haE)
  obtain ⟨⟨-, hT₁⟩, -, hsub, hb⟩ := le_iff.mp har
  have hsT : T₁ ⊆ T := fun _ h ↦ (ZFSet.mem_sep.mp (hsub h)).1
  have hthin : Thin V F T₁ := hb _ (fun _ h ↦ h) hT₁
  obtain ⟨h1T, -⟩ := node_mem_of_subtree hT₁.1 (hrB h1) fun v hv ↦ (ZFSet.mem_sep.mp (hsub hv)).2
  obtain ⟨t', ht', hvt, hni⟩ : ∃ t' ∈ T₁, snoc s (zfNat 1) ⊆ t' ∧
      ∀ b, ZFSet.pair j b ∈ e → t' ∉ b := by
    by_cases hex : ∃ b, ZFSet.pair j b ∈ e
    · obtain ⟨b, hb⟩ := hex
      obtain ⟨t', ht', h, hn⟩ := hav b hb _ hsT hthin _ h1T
      exact ⟨t', ht', h, fun c hc ↦ he j hj _ _ hb hc ▸ hn⟩
    · exact ⟨_, h1T, fun _ h ↦ h, fun b hb ↦ (hex ⟨b, hb⟩).elim⟩
  have hpt : ∀ {b c : ZFSet.{u}}, ZFSet.pair (dom s) b ∈ t' → ZFSet.pair (dom s) c ∈ t' → b = c :=
    fun h h' ↦ (finSeqs_isFunction (node_fin (hT₁.1.2.1 ht'))).2 _ _ _ h h'
  have h1t : ZFSet.pair (dom s) (zfNat 1) ∈ t' := hvt (mem_snoc.mpr (.inl rfl))
  have hcE := hE.cone _ _ haE t' ht'
  have hl := cone_le (hE.cond _ haE) ht'
  have hp := parts_mem hc
  have hp' := parts_mem (hE.cond _ hcE)
  refine ⟨_, hcE, t', hT₁.1.2.1 ht', T, hp.1, F, hp.2, _, hp'.1, _, hp'.2, rfl, rfl,
    ZFSet.mem_sep.mpr ⟨ht', .inl fun _ h ↦ h⟩, fun _ h ↦ hvt (subset_snoc _ _ (hts h)),
    ⟨_, hrB h1, hvt, fun h ↦ ?_⟩, hl.trans (har.trans (cone_le hc h1)),
    fun v hv ↦ (ZFSet.mem_sep.mp hv).2,
    ⟨_, h0, fun _ h ↦ subset_snoc _ _ (hts h), fun h ↦ ?_, fun h ↦ ?_⟩, ⟨_, haE, haD, hl⟩,
    fun b _ ↦ hni b⟩
  · have hm : dom s ∈ dom s := mem_dom.mpr ⟨_, hts (h (mem_snoc.mpr (.inl rfl)))⟩
    exact ZFSet.mem_irrefl _ hm
  · exact empty_ne_zfNat_one (hpt (h (mem_snoc.mpr (.inl rfl))) h1t)
  · exact empty_ne_zfNat_one ((finSeqs_isFunction (node_fin (hrB h0))).2 _ _ _
      (mem_snoc.mpr (.inl rfl)) (h h1t))

private theorem definable_next (hE : E ∈ V) (hD : D ∈ V) (he : e ∈ V) :
    DefinablePred V (fun ρ ↦ Next V E D e (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have hl := definable_le (promisePoset V)
  unfold Next
  zfdef [hl]

/-- What the construction of a point produces, step by step. -/
private structure Seq (V : Set ZFSet.{u}) [TransitiveModel V] (E D e T₀ F₀ f : ZFSet.{u})
    (T F t : ℕ → ZFSet.{u}) : Prop where
  mem : f ∈ V
  isFunc : ZFSet.IsFunc ZFSet.omega (ZFSet.prod E rndBinSeqs.{u}) f
  entry : ∀ j, ZFSet.pair (zfNat j) (ZFSet.pair (ZFSet.pair (T j) (F j)) (t j)) ∈ f
  tree_zero : T 0 = T₀
  family_zero : F 0 = F₀
  node_zero : t 0 = ∅
  pool : ∀ j, ZFSet.pair (T j) (F j) ∈ E
  node : ∀ j, t j ∈ T j
  stem : ∀ j, ∀ v ∈ T j, v ⊆ t j ∨ t j ⊆ v
  mono : ∀ j, t j ⊆ t (j + 1)
  long : ∀ j, ∃ d ∈ rndBinSeqs.{u}, d ⊆ t (j + 1) ∧ ¬ d ⊆ t j
  le : ∀ j, (promisePoset V).Le (ZFSet.pair (T (j + 1)) (F (j + 1))) (ZFSet.pair (T j) (F j))
  split : ∀ j, ∃ u ∈ T j, t j ⊆ u ∧ ¬u ⊆ t (j + 1) ∧ ¬t (j + 1) ⊆ u
  req : ∀ j, ∃ a ∈ E, ZFSet.pair (zfNat j) a ∈ D ∧
    (promisePoset V).Le (ZFSet.pair (T (j + 1)) (F (j + 1))) a
  avoid : ∀ j a, ZFSet.pair (zfNat j) a ∈ e → t (j + 1) ∉ a

private theorem exists_seq (hE : Pool V E D) (hr : ZFSet.pair T F ∈ E) (heV : e ∈ V)
    (he : ∀ n ∈ ZFSet.omega.{u}, ∀ a b, ZFSet.pair n a ∈ e → ZFSet.pair n b ∈ e → a = b)
    (hav : ∀ n a, ZFSet.pair n a ∈ e → ∀ S, S ⊆ T → Thin V F S → Sparse a S) :
    ∃ f Tj Fj t, Seq V E D e T F f Tj Fj t := by
  have hbV : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hc := hE.cond _ hr
  obtain ⟨f, hf, hF, q, t, hq0, ht0, hft, hs⟩ := partial_sequence hE.mem hbV hr
    empty_mem_rndBinSeqs (definable_next hE.mem hE.req_mem heV)
  have hqt (j : ℕ) : q j ∈ E ∧ t j ∈ rndBinSeqs.{u} := by
    have h := apply_mem_codomain hF (zfNat_mem_omega j)
    rw [hft] at h
    exact ZFSet.pair_mem_prod.mp h
  choose Tj Fj hTF using fun j ↦ exists_pair (hE.cond _ (hqt j).1)
  have h0 := ZFSet.pair_inj.mp ((hTF 0).symm.trans hq0)
  have hinv (j : ℕ) : (promisePoset V).Le (q j) (ZFSet.pair T F) ∧ t j ∈ Tj j ∧
      ∀ v ∈ Tj j, v ⊆ t j ∨ t j ⊆ v := by
    induction j with
    | zero =>
      rw [hq0, h0.1, ht0]
      exact ⟨.refl hc, (mem_iff.mp hc).2.1.2.2.1, fun v _ ↦ .inr (ZFSet.empty_subset v)⟩
    | succ j ih =>
      obtain ⟨hl, ht, -⟩ := ih
      have hqE := (hqt j).1
      rw [hTF j] at hqE hl
      obtain ⟨-, -, hsub, hb⟩ := le_iff.mp hl
      obtain ⟨T₁, -, F₁, -, T₂, -, F₂, -, h₁, h₂, h₃, -, -, h₄, h₅, -⟩ := hs j (by
        rw [hTF j]
        exact exists_next hE he (zfNat_mem_omega j) hqE ht fun a ha S hS hS' ↦
          hav _ a ha S (fun _ h ↦ hsub (hS h)) (hb S hS hS'))
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hTF (j + 1)).symm.trans h₂)
      exact ⟨h₄.trans (hTF j ▸ hl), h₃, h₅⟩
  have hN (j : ℕ) : Next V E D e (zfNat j) (q j) (t j) (q (j + 1)) (t (j + 1)) := by
    obtain ⟨hl, ht, -⟩ := hinv j
    have hqE := (hqt j).1
    rw [hTF j] at hqE hl
    obtain ⟨-, -, hsub, hb⟩ := le_iff.mp hl
    refine hs j ?_
    rw [hTF j]
    exact exists_next hE he (zfNat_mem_omega j) hqE ht fun a ha S hS hS' ↦
      hav _ a ha S (fun _ h ↦ hsub (hS h)) (hb S hS hS')
  have hN' (j : ℕ) : t j ⊆ t (j + 1) ∧ (∃ d ∈ rndBinSeqs.{u}, d ⊆ t (j + 1) ∧ ¬ d ⊆ t j) ∧
      (promisePoset V).Le (q (j + 1)) (q j) ∧
      (∃ u ∈ Tj j, t j ⊆ u ∧ ¬u ⊆ t (j + 1) ∧ ¬t (j + 1) ⊆ u) ∧
      (∃ a ∈ E, ZFSet.pair (zfNat j) a ∈ D ∧ (promisePoset V).Le (q (j + 1)) a) ∧
      ∀ a ∈ V, ZFSet.pair (zfNat j) a ∈ e → t (j + 1) ∉ a := by
    obtain ⟨T₁, -, F₁, -, T₂, -, F₂, -, h₁, -, -, h₂, h₃, h₄, -, h₅, h₆, h₇⟩ := hN j
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hTF j).symm.trans h₁)
    exact ⟨h₂, h₃, h₄, h₅, h₆, h₇⟩
  refine ⟨f, Tj, Fj, t, hf, hF, fun j ↦ ?_, h0.1, h0.2, ht0, fun j ↦ hTF j ▸ (hqt j).1,
    fun j ↦ (hinv j).2.1, fun j ↦ (hinv j).2.2, fun j ↦ (hN' j).1, fun j ↦ (hN' j).2.1,
    fun j ↦ hTF j ▸ hTF (j + 1) ▸ (hN' j).2.2.1, fun j ↦ (hN' j).2.2.2.1,
    fun j ↦ hTF (j + 1) ▸ (hN' j).2.2.2.2.1, fun j a ha ↦ (hN' j).2.2.2.2.2 a ?_ ha⟩
  · rw [← hTF, ← hft]
    exact pair_apply_mem (isFunction_of_isFunc hF)
      ((dom_eq_of_isFunc hF).symm ▸ zfNat_mem_omega j)
  · exact trans (trans (trans heV ha) (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_pair.mpr (.inr rfl))

/-- The glued tree and family of a sequence. -/
private structure Glued (V : Set ZFSet.{u}) [TransitiveModel V] (T F t : ℕ → ZFSet.{u})
    (T' F' y : ZFSet.{u}) : Prop where
  point : IsPoint y
  node : ∀ j, t j ⊆ y
  init : ∀ u ∈ rndBinSeqs.{u}, u ⊆ y → ∃ j, u ⊆ t j
  tree : ∀ u, u ∈ T' ↔ u ∈ rndBinSeqs.{u} ∧ ∀ j, t j ⊆ u → u ∈ T j
  tree_mem : T' ∈ V
  rows : Rows V F'
  family : ∀ b, b ∈ F' ↔ b ∈ nodeSets V ∧ ∃ j, ∃ a ∈ F j, IsCut b a (T j)

private theorem exists_glued {f T₀ F₀ : ZFSet.{u}} {T F t : ℕ → ZFSet.{u}} (hE : Pool V E D)
    (H : Seq V E D e T₀ F₀ f T F t) : ∃ T' F' y, y ∈ V ∧ Glued V T F t T' F' y := by
  have hbV : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have hEV := hE.mem
  have hf := H.mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hcond (j : ℕ) := mem_iff.mp (hE.cond _ (H.pool j))
  have htB (j : ℕ) : t j ∈ rndBinSeqs.{u} := (hcond j).2.1.2.1 (H.node j)
  have hlen (j : ℕ) : zfNat j ⊆ dom (t j) := by
    induction j with
    | zero => exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    | succ j ih =>
      obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs (htB j)
      obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs (htB (j+1))
      rw [hn]
      rw [hm] at ih
      refine zfNat_subset_iff.mpr (Nat.succ_le_of_lt (lt_of_le_of_lt (zfNat_subset_iff.mp ih) ?_))
      by_contra hle
      obtain ⟨d, hd, hdt, hnd⟩ := H.long j
      have hle' : dom (t (j+1)) ⊆ dom (t j) := hm ▸ hn ▸ zfNat_subset_iff.mpr (not_lt.mp hle)
      exact hnd ((finSeqs_eq_of_subset_dom (node_fin (htB j)) (node_fin (htB (j+1)))
        (H.mono j) hle').symm ▸ hdt)
  have huniq {j : ℕ} {a b : ZFSet.{u}} (h : ZFSet.pair (zfNat j) (ZFSet.pair a b) ∈ f) :
      a = ZFSet.pair (T j) (F j) ∧ b = t j :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc H.isFunc).2 _ _ _ h (H.entry j))
  let T' := ZFSet.sep (fun u ↦ ∀ j ∈ ZFSet.omega.{u}, ∀ a ∈ E, ∀ b ∈ rndBinSeqs.{u},
    ZFSet.pair j (ZFSet.pair a b) ∈ f → b ⊆ u → ∃ T ∈ nodeSets V, ∃ F ∈ families V,
      a = ZFSet.pair T F ∧ u ∈ T) rndBinSeqs.{u}
  let y := ZFSet.sep (fun p ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ a ∈ E, ∃ b ∈ rndBinSeqs.{u},
    ZFSet.pair j (ZFSet.pair a b) ∈ f ∧ p ∈ b) (ZFSet.prod ZFSet.omega (zfNat 2))
  let X := ZFSet.sep (fun a ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ rndBinSeqs.{u},
    ZFSet.pair j (ZFSet.pair a b) ∈ f) E
  have hX : X ∈ V := sep_mem_of_definable (by zfdef) hEV
  have hXi {a} : a ∈ X ↔ ∃ j : ℕ, a = ZFSet.pair (T j) (F j) := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, j, hj, b, _, h⟩ ↦ ?_, ?_⟩
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨j, (huniq h).1⟩
    · rintro ⟨j, rfl⟩
      exact ⟨H.pool j, _, zfNat_mem_omega j, _, htB j, H.entry j⟩
  have hXc : IsCountableIn V X := by
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hX hw
      (P := fun a j ↦ ∃ b ∈ rndBinSeqs.{u}, ZFSet.pair j (ZFSet.pair a b) ∈ f) (by zfdef)
      fun a ha ↦ by
        obtain ⟨-, j, hj, b, hb, h⟩ := ZFSet.mem_sep.mp ha
        exact ⟨j, hj, b, hb, h⟩
    refine ⟨g, hg, hgf, fun a ha b hb j _ haj hbj ↦ ?_⟩
    obtain ⟨c, -, h⟩ := hgs a ha
    obtain ⟨d, -, h'⟩ := hgs b hb
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) haj] at h
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hbj] at h'
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc H.isFunc).2 _ _ _ h h')).1
  have hy (p) : p ∈ y ↔ ∃ j : ℕ, p ∈ t j := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, j, hj, a, _, b, _, hab, hp⟩ ↦ ?_, fun ⟨j, hp⟩ ↦ ⟨?_,
      _, zfNat_mem_omega j, _, H.pool j, _, htB j, H.entry j, hp⟩⟩
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨j, (huniq hab).2 ▸ hp⟩
    · obtain ⟨n, -, hn⟩ := exists_isFunc_of_mem_rndBinSeqs (htB j)
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hn.1 hp)
      exact ZFSet.pair_mem_prod.mpr
        ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha, hb⟩
  have hyp : IsPoint y := point_of_chain htB H.mono hlen hy
  have hty (j : ℕ) : t j ⊆ y := fun p hp ↦ (hy p).mpr ⟨j, hp⟩
  refine ⟨T', cuts V X, y, sep_mem_of_definable (by zfdef)
    (prod_mem omega_mem (trans omega_mem (zfNat_mem_omega 2))), hyp, hty, fun u hu h ↦ ?_,
    fun u ↦ ?_, sep_mem_of_definable (by zfdef) hbV, rows_cuts hX hXc fun c hc ↦ ?_, fun b ↦ ?_⟩
  · obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs hu
    exact ⟨n, node_subset (isFunction_of_isFunc hyp) hu h (hty n) (hn ▸ hlen n)⟩
  · refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨fun h j hj ↦ ?_,
      fun h j hj a _ b _ hab hb ↦ ?_⟩)
    · obtain ⟨T₁, -, F₁, -, he, hu⟩ := h _ (zfNat_mem_omega j) _ (H.pool j) _ (htB j) (H.entry j) hj
      exact (ZFSet.pair_inj.mp he).1 ▸ hu
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨rfl, rfl⟩ := huniq hab
      have hp := parts_mem (hE.cond _ (H.pool j))
      exact ⟨_, hp.1, _, hp.2, rfl, h j hb⟩
  · obtain ⟨j, rfl⟩ := hXi.mp hc
    exact ⟨_, _, rfl, (hcond j).1, (hcond j).2.1.2.1, fun v hv s hs hsv ↦
      (hcond j).2.1.prefix_mem hv (node_fin hs) hsv⟩
  · refine mem_cuts.trans (and_congr_right fun _ ↦ ⟨?_, ?_⟩)
    · rintro ⟨T₁, -, F₁, -, h, a, ha, hc⟩
      obtain ⟨j, hj⟩ := hXi.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hj
      exact ⟨j, a, ha, hc⟩
    · rintro ⟨j, a, ha, hc⟩
      have hp := parts_mem (hE.cond _ (H.pool j))
      exact ⟨_, hp.1, _, hp.2, hXi.mpr ⟨j, rfl⟩, a, ha, hc⟩

/-- Below a member of the pool there is a condition around a point which lies in none of the
countably many sets listed by `e`, provided that these sets are nowhere dense in all trees which can
occur. -/
theorem exists_ray (hE : Pool V E D) (hr : ZFSet.pair T F ∈ E) (heV : e ∈ V)
    (he : ∀ n ∈ ZFSet.omega.{u}, ∀ a b, ZFSet.pair n a ∈ e → ZFSet.pair n b ∈ e → a = b)
    (hav : ∀ n a, ZFSet.pair n a ∈ e → ∀ S, S ⊆ T → Thin V F S → Sparse a S) :
    ∃ T' F' y, y ∈ V ∧ (promisePoset V).Le (ZFSet.pair T' F') (ZFSet.pair T F) ∧
      Ray V E D T' F' y ∧
        ∀ n ∈ ZFSet.omega.{u}, ∀ a, ZFSet.pair n a ∈ e → ¬Branch a y := by
  obtain ⟨f, T, F, t, H⟩ := exists_seq hE hr heV he hav
  obtain ⟨T', F', y, hyV, hG⟩ := exists_glued hE H
  have hcond (j : ℕ) := mem_iff.mp (hE.cond _ (H.pool j))
  have htB (j : ℕ) : t j ∈ rndBinSeqs.{u} := (hcond j).2.1.2.1 (H.node j)
  have hyf := isFunction_of_isFunc hG.point
  have htm {i j : ℕ} (h : i ≤ j) : t i ⊆ t j := by
    induction h with
    | refl => exact fun _ h ↦ h
    | step _ ih => exact fun _ h ↦ H.mono _ (ih h)
  have hqm {i j : ℕ} (h : i ≤ j) :
      (promisePoset V).Le (ZFSet.pair (T j) (F j)) (ZFSet.pair (T i) (F i)) := by
    induction h with
    | refl => exact .refl (hE.cond _ (H.pool i))
    | step _ ih => exact (H.le _).trans ih
  have hTm {i j : ℕ} (h : i ≤ j) : T j ⊆ T i := (le_iff.mp (hqm h)).2.2.1
  have hT'B : T' ⊆ rndBinSeqs.{u} := fun u hu ↦ ((hG.tree u).mp hu).1
  have hpre (v) (hv : v ∈ T') (w) (hw : w ∈ rndBinSeqs.{u}) (h : w ⊆ v) : w ∈ T' :=
    (hG.tree w).mpr ⟨hw, fun j hj ↦ (hcond j).2.1.prefix_mem
      (((hG.tree v).mp hv).2 j fun _ h' ↦ h (hj h')) (node_fin hw) h⟩
  have hbranch (u) (hu : u ∈ rndBinSeqs.{u}) (h : u ⊆ y) : u ∈ T' := by
    obtain ⟨n, hn⟩ := hG.init u hu h
    exact (hG.tree u).mpr ⟨hu, fun j _ ↦ (hcond j).2.1.prefix_mem
      (hTm (le_max_left j n) (H.node (max j n))) (node_fin hu)
        fun _ h ↦ htm (le_max_right j n) (hn h)⟩
  -- A cone off the point is a cone of a condition of the sequence.
  have hoff (u) (hu : u ∈ T') (hny : ¬u ⊆ y) : ∃ j, u ∈ T j ∧
      (∀ i, ∀ v ∈ rndBinSeqs.{u}, u ⊆ v → t i ⊆ v → i ≤ j) := by
    have huB := hT'B hu
    have hex : ∃ k, ¬t k ⊆ u := by
      by_contra h
      push Not at h
      obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs huB
      obtain ⟨w, hw, hwy, hd⟩ := exists_node hG.point (n + 1)
      obtain ⟨j, hj⟩ := hG.init w hw hwy
      have := finSeqs_subset_dom_of_subset fun _ h' ↦ h j (hj h')
      rw [hd, hn] at this
      exact absurd (zfNat_subset_iff.mp this) (by omega)
    classical
    let k := Nat.find hex
    have hk : ¬t k ⊆ u := Nat.find_spec hex
    have hk0 : k ≠ 0 := fun h ↦ hk (by rw [h, H.node_zero]; exact ZFSet.empty_subset _)
    obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero hk0
    have hju : t j ⊆ u := by
      by_contra h
      exact Nat.find_min hex (show j < k by omega) h
    refine ⟨j, ((hG.tree u).mp hu).2 j hju, fun i v hv huv hiv ↦ ?_⟩
    by_contra hij
    have hki : t k ⊆ t i := htm (by omega)
    rcases node_comparable (finSeqs_isFunction (node_fin hv)) huB (htB k) huv
      (fun _ h ↦ hiv (hki h)) with h | h
    · exact hny fun _ h' ↦ hG.node k (h h')
    · exact hk h
  have hcone (u) (hu : u ∈ T') (hny : ¬u ⊆ y) : ∃ T₁ F₁, ZFSet.pair T₁ F₁ ∈ E ∧ u ∈ T₁ ∧ T₁ ⊆ T' ∧
      (∀ v ∈ T₁, v ⊆ u ∨ u ⊆ v) ∧ Thin V F₁ T₁ ∧
        ∀ S, S ⊆ T₁ → Thin V F₁ S → Thin V F' S := by
    have huB := hT'B hu
    obtain ⟨j, huj, hj⟩ := hoff u hu hny
    refine ⟨subtreeAt (T j) u, F j, hE.cone _ _ (H.pool j) u huj,
      ZFSet.mem_sep.mpr ⟨huj, .inl fun _ h ↦ h⟩, fun v hv ↦ ?_, fun v hv ↦ (ZFSet.mem_sep.mp hv).2,
      (hcond j).2.subtree huj, fun S hS ht ↦ ⟨ht.1, fun b hb v₀ hv₀ ↦ ?_⟩⟩
    · obtain ⟨hvj, h | h⟩ := ZFSet.mem_sep.mp hv
      · exact hpre u hu v ((hcond j).2.1.2.1 hvj) h
      · have hvB := (hcond j).2.1.2.1 hvj
        exact (hG.tree v).mpr ⟨hvB, fun i hi ↦ hTm (hj i v hvB h hi) hvj⟩
    · obtain ⟨v, hv, hv₀v, huv⟩ := (node_mem_of_subtree ht.1 huB
        fun v hv ↦ (ZFSet.mem_sep.mp (hS hv)).2).2 v₀ hv₀
      by_cases hvb : v ∈ b
      · obtain ⟨-, i, a, ha, hc⟩ := (hG.family b).mp hb
        have hvB := ht.1.2.1 hv
        have hij : i ≤ j := by
          rcases H.stem i v ((hc v hvB).mp hvb).2 with h | h
          · exact (hny fun _ h' ↦ hG.node i (h (huv h'))).elim
          · exact hj i v hvB huv h
        obtain ⟨s, hs, hvs, hn⟩ := ((le_iff.mp (hqm hij)).2.2.2 S
          (fun _ h ↦ (ZFSet.mem_sep.mp (hS h)).1) ht).2 a ha v hv
        exact ⟨s, hs, fun _ h ↦ hvs (hv₀v h), fun h ↦ hn ((hc s (ht.1.2.1 hs)).mp h).1⟩
      · exact ⟨v, hv, hv₀v, hvb⟩
  have hsplit (v) (hv : v ∈ rndBinSeqs.{u}) (hvy : v ⊆ y) : ∃ u ∈ T', v ⊆ u ∧ ¬u ⊆ y := by
    obtain ⟨j, hj⟩ := hG.init v hv hvy
    obtain ⟨u, hu, htu, hn, hn'⟩ := H.split j
    have huB := (hcond j).2.1.2.1 hu
    refine ⟨u, (hG.tree u).mpr ⟨huB, fun i hi ↦ hTm ?_ hu⟩, fun _ h ↦ htu (hj h), fun h ↦ ?_⟩
    · by_contra hij
      exact hn' fun _ h ↦ hi (htm (show j + 1 ≤ i by omega) h)
    · rcases node_comparable hyf huB (htB (j+1)) h (hG.node _) with h | h
      · exact hn h
      · exact hn' h
  have hleave (v) (hv : v ∈ T') : ∃ u ∈ T', v ⊆ u ∧ ¬u ⊆ y := by
    by_cases h : v ⊆ y
    · exact hsplit v (hT'B hv) h
    · exact ⟨v, hv, fun _ h ↦ h, h⟩
  have hperfect : IsSacksTree V T' := by
    refine ⟨hG.tree_mem, hT'B, hbranch ∅ empty_mem_rndBinSeqs (ZFSet.empty_subset _),
      fun v hv w hw h ↦ hpre v hv w (prefix_mem_rndBinSeqs (hT'B hv) hw h) h, fun v hv ↦ ?_⟩
    obtain ⟨u, hu, hvu, hny⟩ := hleave v hv
    obtain ⟨T₁, F₁, -, huT, hs, -, ht, -⟩ := hcone u hu hny
    obtain ⟨w, hw, huw, h0, h1⟩ := ht.1.exists_split huT
    exact ⟨w, hs hw, fun _ h ↦ huw (hvu h), hs h0, hs h1⟩
  have hthin : Thin V F' T' := by
    refine ⟨hperfect, fun b hb v hv ↦ ?_⟩
    obtain ⟨u, hu, hvu, hny⟩ := hleave v hv
    obtain ⟨T₁, F₁, -, huT, hs, -, ht, h⟩ := hcone u hu hny
    obtain ⟨w, hw, huw, hn⟩ := (h _ (fun _ h ↦ h) ht).2 b hb u huT
    exact ⟨w, hs hw, fun _ h ↦ huw (hvu h), hn⟩
  have hc' : ZFSet.pair T' F' ∈ (promisePoset V).P := mem_iff.mpr ⟨hG.rows, hthin⟩
  have hdown (j : ℕ) (S) (hS : S ⊆ T j) (ht : Thin V F' S) : Thin V (F j) S := by
    refine ⟨ht.1, fun a ha ↦ ?_⟩
    obtain ⟨b, hb, hc⟩ := exists_cut (V := V) (trans (hcond j).1.mem ha) (hcond j).2.1.1
    exact (hc.sparse_iff hS (hcond j).2.1.2.1).mp (ht.2 b ((hG.family b).mpr ⟨hb, j, a, ha, hc⟩))
  have hle (j : ℕ) (S) (hS : S ⊆ T j) (ht : Thin V F' S) :
      (promisePoset V).Le (ZFSet.pair S F') (ZFSet.pair (T j) (F j)) :=
    le_iff.mpr ⟨⟨hG.rows, ht⟩, hcond j, hS, fun W hW ↦ hdown j W fun _ h ↦ hS (hW h)⟩
  refine ⟨T', F', y, hyV, H.tree_zero ▸ H.family_zero ▸ hle 0 T' (fun u hu ↦
    ((hG.tree u).mp hu).2 0 (H.node_zero ▸ ZFSet.empty_subset _)) hthin,
    ⟨hc', hG.point, hbranch, fun u hu hny ↦ ?_, hsplit, fun n hn v hv hvy ↦ ?_⟩,
    fun n hn a ha hb ↦ ?_⟩
  · obtain ⟨T₁, F₁, hE₁, huT, hs, hcomp, ht, h⟩ := hcone u hu hny
    have hp := parts_mem (hE.cond _ hE₁)
    exact ⟨T₁, hp.1, F₁, hp.2, hE₁, huT, le_iff.mpr ⟨mem_iff.mp (hE.cond _ hE₁), ⟨hG.rows, hthin⟩,
      hs, h⟩, hcomp⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨j, hj⟩ := hG.init v hv hvy
    obtain ⟨a, haE, haD, ha⟩ := H.req n
    let m := max j (n + 1)
    have hm : t m ∈ T' := hbranch _ (htB m) (hG.node m)
    refine ⟨t m, htB m, fun _ h ↦ htm (le_max_left _ _) (hj h), hG.node m, a, haE, haD,
      (hle (n + 1) _ (fun w hw ↦ ?_) (hthin.subtree hm)).trans ha⟩
    obtain ⟨hw, h | h⟩ := ZFSet.mem_sep.mp hw
    · exact (hcond _).2.1.prefix_mem (hTm (le_max_right j (n + 1)) (H.node m))
        (node_fin (hT'B hw)) h
    · exact ((hG.tree w).mp hw).2 _ fun _ h' ↦ h (htm (le_max_right j (n + 1)) h')
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact H.avoid n a ha (hb _ (htB _) (hG.node _))

end TopologyByExample.Forcing.PartitionPromise
