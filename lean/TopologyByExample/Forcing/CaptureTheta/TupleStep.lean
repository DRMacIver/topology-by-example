/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TupleNames
public import TopologyByExample.Forcing.CaptureTheta.TupleTower
public import TopologyByExample.Forcing.CaptureTheta.TreeStep

/-!
# Successor steps on `TupleTower` (`shift_borel` and `tree_step`)

We prove the two non-fan successor-step preservation theorems for
`TupleTower M X`:

1. `dropLast_dropFirst`, `dropFirst_dropFirst`: elementary tuple-reindexing
   identities matching `Nat.add_assoc`.
2. `upwardBelow_projImage`: pushing `upwardBelow` forward along `belowGraph`
   recovers `upwardBelow` of the projected generic filter.
3. `TupleTower.shift_borel`: Case 2 `C_l ↾ B` shift preserving all
   `TupleTower` laws (`shift' = T.shift + l`, `z_name' n` evaluating to
   `dropFirst l n z_{l+n}`).
4. `treeProdFstGraph`, `hasProjection_treeProdFst`: the left-factor forcing
   projection `treeProdPoset → P`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {X q₀ : ZFSet.{u}} {l n k : ℕ}

/-! ### Elementary tuple-reindexing identities -/

/-- `dropLast n` commutes with `dropFirst l (n + k)`. -/
theorem dropLast_dropFirst {V : Set ZFSet.{u}} [TransitiveModel V] {A t : ZFSet.{u}}
    (hA : A ∈ V) (ht : t ∈ tuples V A (zfNat (l + (n + k)))) :
    dropLast n (dropFirst l (n + k) t) = dropFirst l n (dropLast (l + n) t) := by
  have htf := (mem_tuples hA (zfNat_mem_omega (l + (n + k)))).mp ht
  have ht_r : ZFSet.IsFunc (zfNat ((l + n) + k)) A t := by rwa [Nat.add_assoc]
  have hdf1 : ZFSet.IsFunc (zfNat (n + k)) A (dropFirst l (n + k) t) :=
    tuple_func fun i ↦ apply_mem_codomain htf (index_mem (Fin.natAdd l i))
  have hdl2 : ZFSet.IsFunc (zfNat (l + n)) A (dropLast (l + n) t) := dropLast_func ht_r
  have hL : ZFSet.IsFunc (zfNat n) A (dropLast n (dropFirst l (n + k) t)) :=
    dropLast_func hdf1
  have hR : ZFSet.IsFunc (zfNat n) A (dropFirst l n (dropLast (l + n) t)) :=
    tuple_func fun i ↦ apply_mem_codomain hdl2 (index_mem (Fin.natAdd l i))
  refine func_ext hL hR fun i hi ↦ ?_
  obtain ⟨j, rfl⟩ := index_cases hi
  rw [apply_dropLast hdf1 hi]
  rw [show j.val = (⟨j.val, by omega⟩ : Fin (n + k)).val from rfl,
    apply_dropFirst (l := l) (n := n + k) (i := ⟨j.val, by omega⟩),
    apply_dropFirst (l := l) (n := n) (i := j),
    show l + j.val = (Fin.natAdd l j).val from rfl,
    apply_dropLast ht_r (index_mem (Fin.natAdd l j))]

/-- Iterated `dropFirst` adds the shift offsets. -/
theorem dropFirst_dropFirst {V : Set ZFSet.{u}} [TransitiveModel V] {A t : ZFSet.{u}}
    (hA : A ∈ V) (ht : t ∈ tuples V A (zfNat (l + (n + k)))) :
    dropFirst n k (dropFirst l (n + k) t) = dropFirst (l + n) k t := by
  have htf := (mem_tuples hA (zfNat_mem_omega (l + (n + k)))).mp ht
  have ht_r : ZFSet.IsFunc (zfNat ((l + n) + k)) A t := by rwa [Nat.add_assoc]
  have hdf1 : ZFSet.IsFunc (zfNat (n + k)) A (dropFirst l (n + k) t) :=
    tuple_func fun i ↦ apply_mem_codomain htf (index_mem (Fin.natAdd l i))
  have hL : ZFSet.IsFunc (zfNat k) A (dropFirst n k (dropFirst l (n + k) t)) :=
    tuple_func fun i ↦ apply_mem_codomain hdf1 (index_mem (Fin.natAdd n i))
  have hR : ZFSet.IsFunc (zfNat k) A (dropFirst (l + n) k t) :=
    tuple_func fun i ↦ apply_mem_codomain ht_r (index_mem (Fin.natAdd (l + n) i))
  refine func_ext hL hR fun i hi ↦ ?_
  obtain ⟨j, rfl⟩ := index_cases hi
  rw [apply_dropFirst (l := n) (n := k) (i := j),
    show n + j.val = (⟨n + j.val, by omega⟩ : Fin (n + k)).val from rfl,
    apply_dropFirst (l := l) (n := n + k) (i := ⟨n + j.val, by omega⟩),
    apply_dropFirst (l := l + n) (n := k) (i := j)]
  exact congrArg (fun m ↦ apply t (zfNat m)) (by dsimp only; omega)

/-! ### Helper lemmas for `belowPoset` projections -/

/-- Helper: membership in `belowPoset P hB`. -/
private theorem mem_belowP {P : ForcingPoset M.carrier} {B x : ZFSet.{u}} {hB : B ∈ P.P} :
    x ∈ (belowPoset P hB).P ↔ x ∈ P.P ∧ P.Le x B := by
  change x ∈ ZFSet.sep (fun p ↦ P.Le p B) P.P ↔ _
  exact ZFSet.mem_sep

/-- Helper: evaluating `belowGraph` agrees with the underlying projection graph. -/
private theorem apply_belowG {P Q : ForcingPoset M.carrier} {g q₀ x : ZFSet.{u}}
    (hπ : HasProjection P Q g) (hq₀ : q₀ ∈ Q.P) (hx : x ∈ (belowPoset Q hq₀).P) :
    apply (belowGraph P Q g hq₀ hπ) x = apply g x := by
  let PB := belowPoset P (apply_mem_codomain hπ.func hq₀)
  let QB := belowPoset Q hq₀
  have hfunc : ZFSet.IsFunc QB.P PB.P (belowGraph P Q g hq₀ hπ) := by
    refine ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩
    obtain ⟨hyQ, hyq⟩ := mem_belowP.mp hy
    exact ⟨apply g y, Filling.pair_mem_pairSep.mpr ⟨hy, mem_belowP.mpr
      ⟨apply_mem_codomain hπ.func hyQ, hπ.mono y hyQ q₀ hq₀ hyq⟩, rfl⟩,
      fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩
  obtain ⟨hxQ, hxq⟩ := mem_belowP.mp hx
  exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr ⟨hx, mem_belowP.mpr
      ⟨apply_mem_codomain hπ.func hxQ, hπ.mono x hxQ q₀ hq₀ hxq⟩, rfl⟩)

/-- Pushing `upwardBelow` through `projImage` commutes with `belowGraph`. -/
theorem projImage_upwardBelow {P Q : ForcingPoset M.carrier} {g q₀ : ZFSet.{u}}
    (hπ : HasProjection P Q g) (hq₀ : q₀ ∈ Q.P)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (belowPoset Q hq₀) G₁) :
    projImage P g (upwardBelow Q G₁) =
      upwardBelow P (projImage (belowPoset P (apply_mem_codomain hπ.func hq₀))
        (belowGraph P Q g hq₀ hπ) G₁) := by
  let PB := belowPoset P (apply_mem_codomain hπ.func hq₀)
  let QB := belowPoset Q hq₀
  ext p
  constructor
  · rintro ⟨hpP, q, ⟨hqQ, c, hcG₁, hcq⟩, hgqp⟩
    have hcQB := hG₁.subset hcG₁
    have hgc : apply (belowGraph P Q g hq₀ hπ) c = apply g c := apply_belowG hπ hq₀ hcQB
    have hgc_PB : apply g c ∈ PB.P :=
      mem_belowP.mpr ⟨apply_mem_codomain hπ.func (mem_belowP.mp hcQB).1,
        hπ.mono c (mem_belowP.mp hcQB).1 q₀ hq₀ (mem_belowP.mp hcQB).2⟩
    refine ⟨hpP, apply g c, ⟨hgc_PB, c, hcG₁, by rw [hgc]; exact PB.le_refl _ hgc_PB⟩,
      (hπ.mono c (mem_belowP.mp hcQB).1 q hqQ hcq).trans hgqp⟩
  · rintro ⟨hpP, p₀, ⟨hp₀PB, c, hcG₁, hcp₀⟩, hp₀p⟩
    have hcQB := hG₁.subset hcG₁
    have hgc := apply_belowG hπ hq₀ hcQB
    have hle : P.Le (apply g c) p :=
      (hgc ▸ (belowPoset_le.mp hcp₀).1).trans hp₀p
    exact ⟨hpP, c, ⟨(mem_belowP.mp hcQB).1, c, hcG₁, Q.le_refl _ (mem_belowP.mp hcQB).1⟩, hle⟩

/-- Helper: transport `StrongThetaTower.shift_borel`'s `forget n k` projection
for `upwardBelow`. -/
theorem shift_borel_projImage (T : TupleTower M X) (l n k : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (T.order l).P)
    {G₁ : Set ZFSet.{u}}
    (hG₁ : IsGeneric ((T.toStrongThetaTower.shift_borel T.X_mem l hq₀).order (n + k)) G₁) :
    let Ts := T.toStrongThetaTower.shift_borel T.X_mem l hq₀
    let G₀ := projImage (Ts.order n) (Ts.forget n k) G₁
    let G₁' : Set ZFSet.{u} := upwardBelow (T.order ((l + n) + k)) G₁
    projImage (T.order (l + n)) (T.forget (l + n) k) G₁' =
      upwardBelow (T.order (l + n)) G₀ := by
  intro Ts G₀ G₁'
  have heq : (l + n) + k = l + (n + k) := Nat.add_assoc l n k
  have hcast_eq : ∀ {a b : ℕ} (h : a = b) (p_a : ZFSet.{u}) (hp_a : p_a ∈ (T.order a).P)
      (p_b : ZFSet.{u}) (hp_b : p_b ∈ (T.order b).P)
      (hp_eq : p_a = p_b),
      belowPoset (T.order a) hp_a = belowPoset (T.order b) hp_b := by
    intro a b h p_a hp_a p_b hp_b hp_eq; subst h; subst hp_eq; rfl
  have hproj_q : apply (T.forget (l + n) k) (T.embed l (n + k) q₀) = T.embed l n q₀ := by
    rw [T.embed_add l n k q₀ hq₀]
    exact T.forget_embed (l + n) k _ (T.embed_mem l n q₀ hq₀)
  have hqb_P : T.embed l (n + k) q₀ ∈ (T.order ((l + n) + k)).P := by
    rw [heq]; exact T.embed_mem l (n + k) q₀ hq₀
  have hG₁_b : IsGeneric (belowPoset (T.order ((l + n) + k)) hqb_P) G₁ := by
    have : Ts.order (n + k) = belowPoset (T.order ((l + n) + k)) hqb_P := by
      change belowPoset (T.order (l + (n + k))) (T.embed_mem l (n + k) q₀ hq₀) = _
      exact hcast_eq heq.symm _ _ _ _ rfl
    exact this ▸ hG₁
  have h := projImage_upwardBelow (T.proj (l + n) k) hqb_P hG₁_b
  have hPB_eq : belowPoset (T.order (l + n)) (apply_mem_codomain (T.proj (l + n) k).func hqb_P) =
      Ts.order n := by
    change _ = belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)
    exact hcast_eq rfl _ _ _ _ hproj_q
  rw [h]
  congr 1
  ext p
  constructor
  · rintro ⟨hp, c, hcG₁, hle⟩
    have hgc : apply (belowGraph (T.order (l + n)) (T.order ((l + n) + k)) (T.forget (l + n) k)
        hqb_P (T.proj (l + n) k)) c = apply (Ts.forget n k) c := by
      have hc_b : c ∈ (belowPoset (T.order ((l + n) + k)) hqb_P).P := hG₁_b.subset hcG₁
      exact (apply_belowG (T.proj (l + n) k) hqb_P hc_b).trans
        (apply_belowG (T.proj (l + n) k) hqb_P hc_b).symm
    have hPB_m : p ∈ (Ts.order n).P := hPB_eq ▸ hp
    refine ⟨hPB_m, c, hcG₁, ?_⟩
    rw [← hgc]
    exact hPB_eq ▸ hle
  · rintro ⟨hp, c, hcG₁, hle⟩
    have hgc : apply (belowGraph (T.order (l + n)) (T.order ((l + n) + k)) (T.forget (l + n) k)
        hqb_P (T.proj (l + n) k)) c = apply (Ts.forget n k) c := by
      have hc_b : c ∈ (belowPoset (T.order ((l + n) + k)) hqb_P).P := hG₁_b.subset hcG₁
      exact (apply_belowG (T.proj (l + n) k) hqb_P hc_b).trans
        (apply_belowG (T.proj (l + n) k) hqb_P hc_b).symm
    have hPB_m : p ∈ (belowPoset (T.order (l + n))
        (apply_mem_codomain (T.proj (l + n) k).func hqb_P)).P := hPB_eq.symm ▸ hp
    refine ⟨hPB_m, c, hcG₁, ?_⟩
    rw [hgc]
    exact hPB_eq.symm ▸ hle

/-! ### `TupleTower.shift_borel` (Case 2 `C_l ↾ B` shift) -/

set_option linter.longDeclaration false in
/-- Shift a `TupleTower M X` across a Case 2 `C_l ↾ B` step below any
condition `q₀ ∈ (T.order l).P`. -/
@[nolint defsWithUnderscore]
def TupleTower.shift_borel (T : TupleTower M X) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (T.order l).P) : TupleTower M X :=
  let Ts := T.toStrongThetaTower.shift_borel T.X_mem l hq₀
  { toStrongThetaTower := Ts
    X_mem := T.X_mem
    X_sub_cantor := T.X_sub_cantor
    z_name := fun n ↦
      dropFirstBelowName (T.order (l + n)) (T.embed_mem l n q₀ hq₀) l n (T.z_name (l + n))
    z_isName := fun n ↦
      ⟨dropFirstBelowName_mem _ _ l n (T.z_isName (l + n)).mem,
       dropFirstBelowName_isName _ _ l n (T.z_name (l + n))⟩
    z_mem_tuples := fun n G hG ↦ by
      obtain ⟨hG', -, hM⟩ := below_to_generic (P := T.order (l + n))
        (hB := T.embed_mem l n q₀ hq₀) hG
      have hval := val_dropFirstBelowName (T.order (l + n)) (T.embed_mem l n q₀ hq₀)
        hG (T.z_isName (l + n)) hG' (T.z_mem_tuples (l + n) _ hG')
      rw [hval]
      have htf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp
        (T.z_mem_tuples (l + n) _ hG')
      have hdf : dropFirst l n (val (upwardBelow (T.order (l + n)) G) (T.z_name (l + n))) ∈
          tuples (M.extend (T.order (l + n)) hG').carrier
            (cantorRealsIn (M.extend (T.order (l + n)) hG').carrier) (zfNat n) :=
        (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mpr
          (tuple_func fun i ↦ apply_mem_codomain htf (index_mem (Fin.natAdd l i)))
      have hce : cantorRealsIn (M.extend (Ts.order n) hG).carrier =
          cantorRealsIn (M.extend (T.order (l + n)) hG').carrier := by
        ext x; simp only [mem_cantorRealsIn, show (M.extend (Ts.order n) hG).carrier =
          (M.extend (T.order (l + n)) hG').carrier from hM]
      have ht_eq : tuples (M.extend (Ts.order n) hG).carrier
            (cantorRealsIn (M.extend (Ts.order n) hG).carrier) (zfNat n) =
          tuples (M.extend (T.order (l + n)) hG').carrier
            (cantorRealsIn (M.extend (T.order (l + n)) hG').carrier) (zfNat n) := by
        ext z
        rw [mem_tuples cantorRealsIn_mem (zfNat_mem_omega n),
          mem_tuples cantorRealsIn_mem (zfNat_mem_omega n), hce]
      rwa [ht_eq]
    z_dropLast := fun n k G hG ↦ by
      have hG₀ : IsGeneric (Ts.order n) (projImage (Ts.order n) (Ts.forget n k) G) :=
        projImage_generic (Ts.proj n k) hG
      obtain ⟨hG', -, hM₁⟩ := below_to_generic (P := T.order (l + (n + k)))
        (hB := T.embed_mem l (n + k) q₀ hq₀) hG
      obtain ⟨hG₀', -, hM₀⟩ := below_to_generic (P := T.order (l + n))
        (hB := T.embed_mem l n q₀ hq₀) hG₀
      have hval₁ := val_dropFirstBelowName (T.order (l + (n + k)))
        (T.embed_mem l (n + k) q₀ hq₀) hG (T.z_isName (l + (n + k))) hG'
        (T.z_mem_tuples (l + (n + k)) _ hG')
      have hval₀ := val_dropFirstBelowName (T.order (l + n))
        (T.embed_mem l n q₀ hq₀) hG₀ (T.z_isName (l + n)) hG₀'
        (T.z_mem_tuples (l + n) _ hG₀')
      rw [hval₁, hval₀, dropLast_dropFirst cantorRealsIn_mem (T.z_mem_tuples (l + (n + k)) _ hG')]
      congr 1
      have heq : (l + n) + k = l + (n + k) := Nat.add_assoc l n k
      have hG'_cast : IsGeneric (T.order ((l + n) + k)) (upwardBelow (T.order ((l + n) + k)) G) :=
        heq ▸ hG'
      have hdrop := T.z_dropLast (l + n) k _ hG'_cast
      have hproj := shift_borel_projImage T l n k hq₀ hG
      rw [hproj] at hdrop
      have hval_cast : ∀ {a b : ℕ} (h : a = b),
          val (upwardBelow (T.order a) G) (T.z_name a) =
            val (upwardBelow (T.order b) G) (T.z_name b) := by
        intro a b h; subst h; rfl
      have h1 := hval_cast heq
      rw [← h1]
      exact hdrop
    code_nonpos_false := fun n k G₀ hG₀ C B hCm hev hnp G₁ hG₁ hproj ↦ by
      obtain ⟨hG₀', -, hM₀⟩ := below_to_generic (P := T.order (l + n))
        (hB := T.embed_mem l n q₀ hq₀) hG₀
      obtain ⟨hG₁', -, hM₁⟩ := below_to_generic (P := T.order (l + (n + k)))
        (hB := T.embed_mem l (n + k) q₀ hq₀) hG₁
      have heq : (l + n) + k = l + (n + k) := Nat.add_assoc l n k
      have hG₁'_c : IsGeneric (T.order ((l + n) + k)) (upwardBelow (T.order ((l + n) + k)) G₁) :=
        heq ▸ hG₁'
      have hproj' : projImage (T.order (l + n)) (T.forget (l + n) k)
          (upwardBelow (T.order ((l + n) + k)) G₁) = upwardBelow (T.order (l + n)) G₀ := by
        rw [shift_borel_projImage T l n k hq₀ hG₁, hproj]
      have hval₁ := val_dropFirstBelowName (T.order (l + (n + k)))
        (T.embed_mem l (n + k) q₀ hq₀) hG₁ (T.z_isName (l + (n + k))) hG₁'
        (T.z_mem_tuples (l + (n + k)) _ hG₁')
      rw [hval₁, dropFirst_dropFirst cantorRealsIn_mem (T.z_mem_tuples (l + (n + k)) _ hG₁')]
      have htr : ∀ (V₁ V₂ : Set ZFSet.{u}) [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → ∀ x, evalCodeOn V₁ k C x ↔ evalCodeOn V₂ k C x := by
        intro V₁ V₂ _ _ he x; subst he; exact Iff.rfl
      have htr_ev : ∀ (V₁ V₂ : Set ZFSet.{u}) [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → HasEval V₁ X (zfNat k) C B → HasEval V₂ X (zfNat k) C B := by
        intro V₁ V₂ _ _ he h; subst he; exact h
      have htr_np : ∀ (V₁ V₂ : Set ZFSet.{u}) [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → ¬ Positive V₁ X (zfNat k) B → ¬ Positive V₂ X (zfNat k) B := by
        intro V₁ V₂ _ _ he h; subst he; exact h
      have hnp' := htr_np _ _ hM₀ hnp
      have hev' := htr_ev _ _ hM₀ hev
      have hCm' : C ∈ (M.extend (T.order (l + n)) hG₀').carrier := hM₀ ▸ hCm
      have hfalse := T.code_nonpos_false (l + n) k _ hG₀' C B hCm' hev' hnp' _ hG₁'_c hproj'
      have hval_cast : ∀ {a b : ℕ} (h : a = b),
          val (upwardBelow (T.order a) G₁) (T.z_name a) =
            val (upwardBelow (T.order b) G₁) (T.z_name b) := by
        intro a b h; subst h; rfl
      have hM₁_c : (M.extend (Ts.order (n + k)) hG₁).carrier =
          (M.extend (T.order ((l + n) + k)) hG₁'_c).carrier := by
        have hc : ∀ {a b : ℕ} (h : a = b) (hb : IsGeneric (T.order a) (upwardBelow (T.order a) G₁)),
            (M.extend (T.order a) hb).carrier =
              (M.extend (T.order b) (h ▸ hb)).carrier := by
          intro a b h hb; subst h; rfl
        exact hM₁.trans (hc heq.symm hG₁')
      rw [htr _ _ hM₁_c, ← hval_cast heq]
      exact hfalse
    code_pos_mem_quotient := fun n k G₀ hG₀ C B hCm hev hpos ↦ by
      obtain ⟨hG₀', -, hM₀⟩ := below_to_generic (P := T.order (l + n))
        (hB := T.embed_mem l n q₀ hq₀) hG₀
      have htr_ev : ∀ (V₁ V₂ : Set ZFSet.{u}) [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → HasEval V₁ X (zfNat k) C B → HasEval V₂ X (zfNat k) C B := by
        intro V₁ V₂ _ _ he h; subst he; exact h
      have htr_p : ∀ (V₁ V₂ : Set ZFSet.{u}) [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → Positive V₁ X (zfNat k) B → Positive V₂ X (zfNat k) B := by
        intro V₁ V₂ _ _ he h; subst he; exact h
      obtain ⟨r, hrQC, hrval⟩ := T.code_pos_mem_quotient (l + n) k _ hG₀' C B
        (hM₀ ▸ hCm) (htr_ev _ _ hM₀ hev) (htr_p _ _ hM₀ hpos)
      have heq : (l + n) + k = l + (n + k) := Nat.add_assoc l n k
      have hqb_P : T.embed l (n + k) q₀ ∈ (T.order ((l + n) + k)).P := by
        rw [heq]; exact T.embed_mem l (n + k) q₀ hq₀
      obtain ⟨hrQ, hr0G₀'⟩ := (mem_quotientCarrier (hπ := T.proj (l + n) k) hG₀').mp hrQC
      obtain ⟨-, c₀, hc₀G₀, hc₀_le⟩ := hr0G₀'
      have hc₀_PB : c₀ ∈ (Ts.order n).P := hG₀.subset hc₀G₀
      have hc₀_le' : (T.order (l + n)).Le c₀ (T.embed l n q₀) :=
        (mem_belowP (hB := T.embed_mem l n q₀ hq₀).mp hc₀_PB).2
      -- Find `d ∈ G₀` below `c₀` in the image of `{ r' ∈ Q | r' ≤ r }`.
      let hπ := T.proj (l + n) k
      have hDdef : Definable1 M.carrier fun d ↦
          d ∈ (Ts.order n).P ∧ (T.order (l + n)).Le d c₀ ∧
          ∃ r' ∈ (T.order ((l + n) + k)).P,
            (T.order ((l + n) + k)).Le r' r ∧ apply (T.forget (l + n) k) r' = d := by
        have hPm := (Ts.order n).P_mem
        have hQm := (T.order ((l + n) + k)).P_mem
        have hgm := hπ.mem
        have hrm : r ∈ M.carrier := TransitiveModel.trans hQm hrQ
        have hc₀m : c₀ ∈ M.carrier := TransitiveModel.trans hPm hc₀_PB
        have hle1 := CapturePatterns.le_def (T.order (l + n))
        have hle2 := CapturePatterns.le_def (T.order ((l + n) + k))
        have happ := CaptureVertices.def_app (V := M.carrier)
        have happm := CaptureVertices.app_mem (V := M.carrier)
        zfdef [hle1, hle2, happ, happm]
      obtain ⟨d, hdG₀, ⟨hdPB, hdc₀, r', hr'Q, hr'r, hr'd⟩, -⟩ :=
        hG₀.meets_definable_denseBelow hc₀G₀ hDdef fun e hePB hec₀ ↦ by
          have heP := (mem_belowP (hB := T.embed_mem l n q₀ hq₀).mp hePB).1
          have he_le_r : (T.order (l + n)).Le e (apply (T.forget (l + n) k) r) :=
            (belowPoset_le (hB := T.embed_mem l n q₀ hq₀).mp hec₀).1.trans hc₀_le
          obtain ⟨r', hr'Q, hr'r, hr'e⟩ := hπ.lift r hrQ e heP he_le_r
          have hdP : apply (T.forget (l + n) k) r' ∈ (T.order (l + n)).P :=
            apply_mem_codomain hπ.func hr'Q
          have hde := hr'e.trans (belowPoset_le (hB := T.embed_mem l n q₀ hq₀).mp hec₀).1
          have hdq := hde.trans hc₀_le'
          have hdPB : apply (T.forget (l + n) k) r' ∈ (Ts.order n).P :=
            mem_belowP (hB := T.embed_mem l n q₀ hq₀).mpr ⟨hdP, hdq⟩
          exact ⟨apply (T.forget (l + n) k) r', hdPB,
            belowPoset_le (hB := T.embed_mem l n q₀ hq₀).mpr
              ⟨hr'e, hdq, (mem_belowP (hB := T.embed_mem l n q₀ hq₀).mp hePB).2⟩,
            hdPB, hde, r', hr'Q, hr'r, rfl⟩
      have hr'_below : (T.order ((l + n) + k)).Le r' (T.embed l (n + k) q₀) := by
        rw [T.embed_add l n k q₀ hq₀]
        refine T.pull_cone (l + n) k r' (T.embed l n q₀) hr'Q (T.embed_mem l n q₀ hq₀) ?_
        rw [hr'd]
        exact (mem_belowP (hB := T.embed_mem l n q₀ hq₀).mp hdPB).2
      have hcast_eq : ∀ {a b : ℕ} (h : a = b) (p_a : ZFSet.{u}) (hp_a : p_a ∈ (T.order a).P)
          (p_b : ZFSet.{u}) (hp_b : p_b ∈ (T.order b).P)
          (hp_eq : p_a = p_b),
          belowPoset (T.order a) hp_a = belowPoset (T.order b) hp_b := by
        intro a b h p_a hp_a p_b hp_b hp_eq; subst h; subst hp_eq; rfl
      have hord_eq : Ts.order (n + k) = belowPoset (T.order ((l + n) + k)) hqb_P := by
        change belowPoset (T.order (l + (n + k))) (T.embed_mem l (n + k) q₀ hq₀) = _
        exact hcast_eq heq.symm _ _ _ _ rfl
      have hr'_P : r' ∈ (Ts.order (n + k)).P :=
        hord_eq.symm ▸ mem_belowP.mpr ⟨hr'Q, hr'_below⟩
      have hproj_q : apply (T.forget (l + n) k) (T.embed l (n + k) q₀) = T.embed l n q₀ := by
        rw [T.embed_add l n k q₀ hq₀]
        exact T.forget_embed (l + n) k _ (T.embed_mem l n q₀ hq₀)
      have hfg_r' : apply (Ts.forget n k) r' = d := by
        have hr'_b : r' ∈ (belowPoset (T.order ((l + n) + k)) hqb_P).P := hord_eq ▸ hr'_P
        have h1 := apply_belowG hπ hqb_P hr'_b
        rw [hr'd] at h1
        exact h1
      have hr'_QC : r' ∈ quotientCarrier (Ts.order n) (Ts.order (n + k)) (Ts.forget n k) G₀ :=
        (mem_quotientCarrier (hπ := Ts.proj n k) hG₀).mpr ⟨hr'_P, hfg_r'.symm ▸ hdG₀⟩
      refine ⟨r', hr'_QC, fun G₁ hG₁ hr'G₁ hproj ↦ ?_⟩
      obtain ⟨hG₁', -, hM₁⟩ := below_to_generic (P := T.order (l + (n + k)))
        (hB := T.embed_mem l (n + k) q₀ hq₀) hG₁
      have hG₁'_c : IsGeneric (T.order ((l + n) + k)) (upwardBelow (T.order ((l + n) + k)) G₁) :=
        heq ▸ hG₁'
      have hrG₁' : r ∈ upwardBelow (T.order ((l + n) + k)) G₁ :=
        ⟨hrQ, r', hr'G₁, hr'r⟩
      have hproj' : projImage (T.order (l + n)) (T.forget (l + n) k)
          (upwardBelow (T.order ((l + n) + k)) G₁) = upwardBelow (T.order (l + n)) G₀ := by
        rw [shift_borel_projImage T l n k hq₀ hG₁, hproj]
      have hval₁ := val_dropFirstBelowName (T.order (l + (n + k)))
        (T.embed_mem l (n + k) q₀ hq₀) hG₁ (T.z_isName (l + (n + k))) hG₁'
        (T.z_mem_tuples (l + (n + k)) _ hG₁')
      rw [hval₁, dropFirst_dropFirst cantorRealsIn_mem (T.z_mem_tuples (l + (n + k)) _ hG₁')]
      have htr : ∀ (V₁ V₂ : Set ZFSet.{u}) [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → ∀ x, evalCodeOn V₁ k C x ↔ evalCodeOn V₂ k C x := by
        intro V₁ V₂ _ _ he x; subst he; exact Iff.rfl
      have hval_cast : ∀ {a b : ℕ} (h : a = b),
          val (upwardBelow (T.order a) G₁) (T.z_name a) =
            val (upwardBelow (T.order b) G₁) (T.z_name b) := by
        intro a b h; subst h; rfl
      have hM₁_c : (M.extend (Ts.order (n + k)) hG₁).carrier =
          (M.extend (T.order ((l + n) + k)) hG₁'_c).carrier := by
        have hc : ∀ {a b : ℕ} (h : a = b) (hb : IsGeneric (T.order a) (upwardBelow (T.order a) G₁)),
            (M.extend (T.order a) hb).carrier =
              (M.extend (T.order b) (h ▸ hb)).carrier := by
          intro a b h hb; subst h; rfl
        exact hM₁.trans (hc heq.symm hG₁')
      rw [htr _ _ hM₁_c, ← hval_cast heq]
      exact hrval _ hG₁'_c hrG₁' hproj' }

end TopologyByExample.Forcing.CaptureTheta
