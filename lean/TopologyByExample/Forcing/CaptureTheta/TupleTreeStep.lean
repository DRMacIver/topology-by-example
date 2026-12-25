/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TupleTree

/-!
# `TupleTower.tree_step`: Case 1 Souslin tree step

We finish `TupleTower.tree_step` on top of `CaptureTheta/TupleTree.lean`:

1. `treeProdFstGraph`: the left-factor forcing projection graph
   `treeProdPoset P P₀ g₀ π_name → P` sending `(p, s) ↦ p`.
2. `hasProjection_treeProdFst`, `projImage_treeProdFst_eq_treeFst`.
3. `treeProd_projImage_comm`: projecting `treeProdPoset (T.order (n + k))`
   down to `T.order n` commutes in either order.
4. `hasEval_cantor_of_fixedCounts`: combines `exists_aleph1_rank_of_fixedCounts`
   and `exists_eval_of_rank` to lift a deterministic Borel code's Cantor
   evaluation simultaneously to both `W₁` and `V₁`.
5. `TupleTower.tree_step`: Case 1 `S` tree step preserving every law of
   `TupleTower M X`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration CaptureGuides CaptureBranch

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {X π_name : ZFSet.{u}} {n k : ℕ}

/-! ### Left-factor projection `treeProdPoset P → P` -/

/-- Internal graph of the left projection `(p, s) ↦ p` from `treeProdPoset` to `P`. -/
def treeProdFstGraph (P P₀ : ForcingPoset M.carrier) (g₀ π_name : ZFSet.{u})
    (hπ₀ : HasProjection P₀ P g₀) (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)) : ZFSet.{u} :=
  ZFSet.pairSep (fun pr p ↦ ∃ s ∈ treeDom (aleph1In M.carrier), pr = ZFSet.pair p s)
    (treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev).P P.P

/-- The left projection `(p, s) ↦ p` is a forcing projection `treeProdPoset → P`. -/
theorem hasProjection_treeProdFst {P P₀ : ForcingPoset M.carrier} {g₀ : ZFSet.{u}}
    (hπ₀ : HasProjection P₀ P g₀) (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)) :
    HasProjection P (treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev)
      (treeProdFstGraph P P₀ g₀ π_name hπ₀ hπn hlev) := by
  let PS := treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev
  let gf := treeProdFstGraph P P₀ g₀ π_name hπ₀ hπn hlev
  have hPm := P.P_mem
  have hTDm := treeDom_mem (aleph1In_mem (M := M.carrier))
  have hmem : gf ∈ M.carrier := pairSep_mem (by zfdef) PS.P_mem P.P_mem
  have hfunc : ZFSet.IsFunc PS.P P.P gf := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨p, Filling.pair_mem_pairSep.mpr ⟨hx, hp, s, hs, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨-, -, s', -, he⟩ := Filling.pair_mem_pairSep.mp hy
    exact (ZFSet.pair_inj.mp he).1.symm
  have happ {p s : ZFSet.{u}} (hp : p ∈ P.P) (hs : s ∈ treeDom (aleph1In M.carrier)) :
      apply gf (ZFSet.pair p s) = p :=
    apply_eq_of_mem (isFunction_of_isFunc hfunc)
      (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩, hp, s, hs, rfl⟩)
  refine ⟨hmem, hfunc, ?_, ?_, ?_, ?_⟩
  · change apply gf (ZFSet.pair P.one ∅) = P.one
    exact happ P.one_mem_P (ZFSet.mem_insert ∅ _)
  · intro x hx y hy hle
    obtain ⟨p₁, hp₁, s₁, hs₁, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨p₂, hp₂, s₂, hs₂, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [happ hp₁ hs₁, happ hp₂ hs₂]
    exact (treeProd_le_iff.mp hle).2.2.2.2.1
  · intro p hp
    exact ⟨ZFSet.pair p ∅, ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_insert ∅ _⟩,
      happ hp (ZFSet.mem_insert ∅ _)⟩
  · intro x hx p hp hle
    obtain ⟨q, hq, s, hs, rfl⟩ := ZFSet.mem_prod.mp hx
    rw [happ hq hs] at hle
    refine ⟨ZFSet.pair p s, ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩, ?_, ?_⟩
    · exact treeProd_le_iff.mpr ⟨hp, hs, hq, hs, hle,
        treeNodeLe_refl hπn hlev (apply_mem_codomain hπ₀.func hp) hs⟩
    · rw [happ hp hs]; exact P.le_refl p hp

/-- Helper: `apply (treeProdFstGraph ...) (pair p s) = p`. -/
theorem apply_treeProdFstGraph {P P₀ : ForcingPoset M.carrier} {g₀ p s : ZFSet.{u}}
    (hπ₀ : HasProjection P₀ P g₀) (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    (hp : p ∈ P.P) (hs : s ∈ treeDom (aleph1In M.carrier)) :
    apply (treeProdFstGraph P P₀ g₀ π_name hπ₀ hπn hlev) (ZFSet.pair p s) = p :=
  apply_eq_of_mem (isFunction_of_isFunc (hasProjection_treeProdFst hπ₀ hπn hlev).func)
    (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩, hp, s, hs, rfl⟩)

/-- `projImage` along `treeProdFstGraph` equals `treeFst`. -/
theorem projImage_treeProdFst_eq_treeFst {P P₀ : ForcingPoset M.carrier} {g₀ : ZFSet.{u}}
    (hπ₀ : HasProjection P₀ P g₀) (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    (hH : IsGeneric (treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev) H) :
    projImage P (treeProdFstGraph P P₀ g₀ π_name hπ₀ hπn hlev) H = treeFst H := by
  ext p
  constructor
  · rintro ⟨hpP, x, hxH, hle⟩
    obtain ⟨q, hq, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hxH)
    rw [apply_treeProdFstGraph hπ₀ hπn hlev hq hs] at hle
    exact ⟨s, hH.upward hxH (mem_treeProd_iff.mpr ⟨hpP, hs⟩)
      (treeProd_le_iff.mpr ⟨hq, hs, hpP, hs, hle,
        treeNodeLe_refl hπn hlev (apply_mem_codomain hπ₀.func hq) hs⟩)⟩
  · rintro ⟨s, hpsH⟩
    obtain ⟨hpP, hs⟩ := mem_treeProd_iff.mp (hH.subset hpsH)
    exact ⟨hpP, ZFSet.pair p s, hpsH, by
      rw [apply_treeProdFstGraph hπ₀ hπn hlev hpP hs]; exact P.le_refl p hpP⟩

/-- `treeFst` commutes with `treeProdLeftGraph` projections. -/
theorem treeFst_projImage_left {P Q P₀ : ForcingPoset M.carrier}
    {g g₀Q g₀P : ZFSet.{u}}
    (hπ : HasProjection P Q g)
    (hπQ : HasProjection P₀ Q g₀Q) (hπP : HasProjection P₀ P g₀P)
    (hcomm : ∀ q ∈ Q.P, apply g₀P (apply g q) = apply g₀Q q)
    (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    (hH : IsGeneric (treeProdPoset Q P₀ g₀Q π_name hπQ hπn hlev) H) :
    treeFst (projImage (treeProdPoset P P₀ g₀P π_name hπP hπn hlev)
      (treeProdLeftGraph P Q P₀ g g₀Q g₀P π_name hπQ hπP hπn hlev) H) =
    projImage P g (treeFst H) := by
  let hπS := hasProjection_treeProd_left hπ hπQ hπP hcomm hπn hlev
  have happL {q s : ZFSet.{u}} (hq : q ∈ Q.P) (hs : s ∈ treeDom (aleph1In M.carrier)) :
      apply (treeProdLeftGraph P Q P₀ g g₀Q g₀P π_name hπQ hπP hπn hlev) (ZFSet.pair q s) =
        ZFSet.pair (apply g q) s :=
    apply_eq_of_mem (isFunction_of_isFunc hπS.func)
      (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hs⟩,
        ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hπ.func hq, hs⟩,
        q, hq, s, hs, rfl, rfl⟩)
  ext p
  constructor
  · rintro ⟨s, ⟨hprP, x, hxH, hle⟩⟩
    obtain ⟨q, hq, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hxH)
    rw [happL hq ht] at hle
    exact ⟨(mem_treeProd_iff.mp hprP).1, q, ⟨t, hxH⟩, (treeProd_le_iff.mp hle).2.2.2.2.1⟩
  · rintro ⟨hpP, q, ⟨t, hqtH⟩, hle⟩
    obtain ⟨hq, ht⟩ := mem_treeProd_iff.mp (hH.subset hqtH)
    refine ⟨∅, mem_treeProd_iff.mpr ⟨hpP, ZFSet.mem_insert ∅ _⟩, ZFSet.pair q t, hqtH, ?_⟩
    rw [happL hq ht]
    exact treeProd_le_iff.mpr ⟨apply_mem_codomain hπ.func hq, ht, hpP, ZFSet.mem_insert ∅ _,
      hle, .inl rfl⟩

/-- Helper: lift `HasEval W (cantorRealsIn W) k C A` along `r₀ ∈ W ⊆ V`
to `HasEval V (cantorRealsIn V) k C A'`. -/
private theorem hasEval_cantor_of_rank
    {W V : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel V]
    (hWV : W ⊆ V) {C D r₀ : ZFSet.{u}} (hk : zfNat.{u} k ∈ ZFSet.omega.{u})
    (hCsub : C ⊆ codeBase (zfNat k)) (hdet : IsDetCode C)
    (hCm : C ∈ W) (hDm : D ∈ W) (hr₀m : r₀ ∈ W)
    (h0D : (∅ : ZFSet.{u}) ∈ D)
    (hr₀f : IsFunction r₀) (hdomr₀ : dom r₀ = D)
    (hr₀ω : ∀ s ∈ D, apply r₀ s ∈ aleph1In W)
    (hnode : ∀ s ∈ D,
      (∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∨
      (ZFSet.pair s (zfNat 0) ∈ C ∧ snocSeq s (zfNat 0) ∈ D ∧
        apply r₀ (snocSeq s (zfNat 0)) ∈ apply r₀ s) ∨
      (ZFSet.pair s (zfNat 1) ∈ C ∧ ∀ m ∈ ZFSet.omega.{u},
        snocSeq s m ∈ D ∧ apply r₀ (snocSeq s m) ∈ apply r₀ s)) :
    ∃ A ∈ V, HasEval V (cantorRealsIn V) (zfNat k) C A := by
  have hordV : (aleph1In W).IsOrdinal := isOrdinal_aleph1In (M := W)
  obtain ⟨E, hEm, hce, hdomE⟩ := exists_eval_of_rank (W := V) cantorRealsIn_mem hk
    (hWV hCm) (hWV hDm) (hWV aleph1In_mem) (hWV hr₀m) hordV hr₀f hdomr₀ hr₀ω hnode hdet
  exact ⟨apply E ∅, app_mem E hEm ∅ (empty_mem V),
    ⟨hCsub, hdet, E, hEm, aleph1In W, hWV aleph1In_mem, r₀, hWV hr₀m, hce, hdomE ▸ h0D, rfl⟩⟩

set_option linter.longDeclaration false in
/-- Complete Case 1 Souslin tree step preserving every field of `TupleTower M X`. -/
@[nolint defsWithUnderscore]
def TupleTower.tree_step (T : TupleTower M X) {π_name : ZFSet.{u}}
    (hcomp : ∀ n k p, p ∈ (T.order (n + k)).P →
      apply (T.forget 0 n) (apply (T.forget n k) p) = apply (T.forget 0 (n + k)) p)
    (hπn : Name (T.order 0) π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      LevelData (M.extend (T.order 0) hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    (hTall : ∀ n, ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (T.order n) G),
      LevelData (M.extend (T.order n) hG).carrier (aleph1In M.carrier)
        (val (projImage (T.order 0) (T.forget 0 n) G) π_name) →
      Tall (M.extend (T.order n) hG).carrier (aleph1In M.carrier)
        (val (projImage (T.order 0) (T.forget 0 n) G) π_name)) :
    TupleTower M X where
  toStrongThetaTower := T.toStrongThetaTower.tree_step T.X_mem hcomp hπn hlev hTall
  X_mem := T.X_mem
  X_sub_cantor := T.X_sub_cantor
  z_name n :=
    pullName (treeProdPoset (T.order n) (T.order 0) (T.forget 0 n) π_name
      (proj0_cast T.toStrongThetaTower n) hπn hlev) (T.order n)
      (treeProdFstGraph (T.order n) (T.order 0) (T.forget 0 n) π_name
        (proj0_cast T.toStrongThetaTower n) hπn hlev)
      (T.z_name n)
  z_isName n :=
    let hπF := hasProjection_treeProdFst (proj0_cast T.toStrongThetaTower n) hπn hlev
    ⟨pullName_mem hπF (T.z_isName n).mem,
     isName_pullName _ _ _ (T.z_isName n).isName⟩
  z_mem_tuples n H hH := by
    let hπF := hasProjection_treeProdFst (proj0_cast T.toStrongThetaTower n) hπn hlev
    have hv := val_pullName (P := treeProdPoset (T.order n) (T.order 0) (T.forget 0 n) π_name
      (proj0_cast T.toStrongThetaTower n) hπn hlev) (P₀ := T.order n)
      (g₀ := treeProdFstGraph (T.order n) (T.order 0) (T.forget 0 n) π_name
        (proj0_cast T.toStrongThetaTower n) hπn hlev) hH (T.z_isName n).isName
    rw [projImage_treeProdFst_eq_treeFst (proj0_cast T.toStrongThetaTower n) hπn hlev hH] at hv
    rw [hv]
    have hG := treeProd_fst_generic (hπ₀ := proj0_cast T.toStrongThetaTower n)
      (hπn := hπn) (hlev := hlev) hH
    have hsub : (M.extend (T.order n) hG).carrier ⊆
        (M.extend (treeProdPoset (T.order n) (T.order 0) (T.forget 0 n) π_name
          (proj0_cast T.toStrongThetaTower n) hπn hlev) hH).carrier := fun x hx ↦ by
      have h := projImage_ext_sub hπF hH
      have heq : (M.extend (T.order n) hG).carrier =
          (M.extend (T.order n) (projImage_generic hπF hH)).carrier := by
        change genericExtension _ _ _ = genericExtension _ _ _
        rw [projImage_treeProdFst_eq_treeFst _ hπn hlev hH]
      exact h (heq ▸ hx)
    exact cantor_tuples_sub hsub n (T.z_mem_tuples n (treeFst H) hG)
  z_dropLast n k H hH := by
    let Ts := T.toStrongThetaTower.tree_step T.X_mem hcomp hπn hlev hTall
    have hG₀ : IsGeneric (Ts.order n) (projImage (Ts.order n) (Ts.forget n k) H) :=
      projImage_generic (Ts.proj n k) hH
    have hv₁ := val_pullName
      (P := treeProdPoset (T.order (n + k)) (T.order 0) (T.forget 0 (n + k)) π_name
        (proj0_cast T.toStrongThetaTower (n + k)) hπn hlev)
      (P₀ := T.order (n + k))
      (g₀ := treeProdFstGraph (T.order (n + k)) (T.order 0) (T.forget 0 (n + k)) π_name
        (proj0_cast T.toStrongThetaTower (n + k)) hπn hlev) hH (T.z_isName (n + k)).isName
    rw [projImage_treeProdFst_eq_treeFst _ hπn hlev hH] at hv₁
    have hv₀ := val_pullName
      (P := treeProdPoset (T.order n) (T.order 0) (T.forget 0 n) π_name
        (proj0_cast T.toStrongThetaTower n) hπn hlev)
      (P₀ := T.order n)
      (g₀ := treeProdFstGraph (T.order n) (T.order 0) (T.forget 0 n) π_name
        (proj0_cast T.toStrongThetaTower n) hπn hlev) hG₀ (T.z_isName n).isName
    rw [projImage_treeProdFst_eq_treeFst _ hπn hlev hG₀] at hv₀
    rw [hv₁, hv₀, T.z_dropLast n k (treeFst H)
      (treeProd_fst_generic (hπ₀ := proj0_cast T.toStrongThetaTower (n + k))
        (hπn := hπn) (hlev := hlev) hH)]
    exact congrArg (fun F ↦ val F (T.z_name n))
      (treeFst_projImage_left (T.proj n k) (proj0_cast T.toStrongThetaTower (n + k))
        (proj0_cast T.toStrongThetaTower n) (fun q hq ↦ hcomp n k q hq) hπn hlev hH).symm
  code_nonpos_false n k H₀ hH₀ C B hCm hev hnp H₁ hH₁ hproj := by
    let Ts := T.toStrongThetaTower.tree_step T.X_mem hcomp hπn hlev hTall
    have hG₀ := treeProd_fst_generic (hπ₀ := proj0_cast T.toStrongThetaTower n)
      (hπn := hπn) (hlev := hlev) hH₀
    have hG₁ := treeProd_fst_generic (hπ₀ := proj0_cast T.toStrongThetaTower (n + k))
      (hπn := hπn) (hlev := hlev) hH₁
    have hK₀ := treeProd_snd_generic (hπ₀ := proj0_cast T.toStrongThetaTower n)
      (hπn := hπn) (hlev := hlev) (T.ccc n) hH₀
    have hK₁ := treeProd_snd_generic (hπ₀ := proj0_cast T.toStrongThetaTower (n + k))
      (hπn := hπn) (hlev := hlev) (T.ccc (n + k)) hH₁
    have hG₀₀ := projImage_generic (proj0_cast T.toStrongThetaTower n) hG₀
    have hG₁₀ := projImage_generic (proj0_cast T.toStrongThetaTower (n + k)) hG₁
    let L₀ := (hlev _ hG₀₀).lift_of_height
      (projImage_ext_sub (proj0_cast T.toStrongThetaTower n) hG₀)
      (.inl (ccc_aleph1In_eq M (T.order n) (T.ccc n) hG₀).symm)
    let L₁ := (hlev _ hG₁₀).lift_of_height
      (projImage_ext_sub (proj0_cast T.toStrongThetaTower (n + k)) hG₁)
      (.inl (ccc_aleph1In_eq M (T.order (n + k)) (T.ccc (n + k)) hG₁).symm)
    have hV₀eq := treeProd_extension (hπ₀ := proj0_cast T.toStrongThetaTower n)
      (hπn := hπn) (hlev := hlev) (T.ccc n) hH₀
    have hV₁eq := treeProd_extension (hπ₀ := proj0_cast T.toStrongThetaTower (n + k))
      (hπn := hπn) (hlev := hlev) (T.ccc (n + k)) hH₁
    have hfix₀ : FixedCounts (M.extend (T.order n) hG₀).carrier
        (M.extend (Ts.order n) hH₀).carrier := by
      have hf := (hTall n (treeFst H₀) hG₀ L₀).fixed hK₀
      exact ⟨hV₀eq.symm ▸ hf.sub,
        fun A hA Y hY hYA hYc ↦ hf.old A hA Y (hV₀eq ▸ hY) hYA (hV₀eq ▸ hYc)⟩
    have hsubMW₀ := subset_genericExtension (T.order n) hG₀.one_mem
    have hk := zfNat_mem_omega.{u} k
    obtain ⟨hCW₀, hev₀, -⟩ := hasEval_of_fixedCounts hfix₀ (hsubMW₀ T.X_mem) hk hCm hev
    obtain ⟨hCsub, hdet, E, hEm, α, -, r, hrm, hce, hd0, -⟩ := id hev₀
    obtain ⟨D, hDm, hD, r₀, hr₀m, hr₀f, hdomr₀, hr₀ω, hnode⟩ :=
      exists_aleph1_rank_of_fixedCounts ⟨fun _ h ↦ h, fun _ _ _ h _ _ ↦ h⟩ hk hCW₀ hEm hrm hce
        hdet hCsub
    have h0D : (∅ : ZFSet.{u}) ∈ D := hD.symm ▸ hd0
    have hproj_fst : projImage (T.order n) (T.forget n k) (treeFst H₁) = treeFst H₀ := by
      have hcomm := treeFst_projImage_left (T.proj n k) (proj0_cast T.toStrongThetaTower (n + k))
        (proj0_cast T.toStrongThetaTower n) (fun q hq ↦ hcomp n k q hq) hπn hlev hH₁
      rw [← hcomm]
      exact congrArg treeFst hproj
    have hnp₀ : ¬ Positive (M.extend (T.order n) hG₀).carrier X (zfNat k) B := fun hp ↦
      hnp ((hfix₀.positive_iff (hsubMW₀ T.X_mem) hk).mpr hp)
    have hfalse := T.code_nonpos_false n k (treeFst H₀) hG₀ C B hCW₀ hev₀ hnp₀
      (treeFst H₁) hG₁ hproj_fst
    have hW₀W₁ : (M.extend (T.order n) hG₀).carrier ⊆ (M.extend (T.order (n + k)) hG₁).carrier :=
      fun x hx ↦ projImage_ext_sub (T.proj n k) hG₁ (by
        change x ∈ genericExtension _ _ _ at hx ⊢
        rwa [hproj_fst])
    have hW₁V₁ : (M.extend (T.order (n + k)) hG₁).carrier ⊆
        (M.extend (Ts.order (n + k)) hH₁).carrier := fun x hx ↦
      projImage_ext_sub (hasProjection_treeProdFst
        (proj0_cast T.toStrongThetaTower (n + k)) hπn hlev) hH₁ (by
        change x ∈ genericExtension _ _ _ at hx ⊢
        rwa [projImage_treeProdFst_eq_treeFst _ hπn hlev hH₁])
    have he1 := hasEval_cantor_of_rank hW₀W₁ hk hCsub hdet hCW₀ hDm hr₀m h0D hr₀f hdomr₀ hr₀ω hnode
    have he2 := hasEval_cantor_of_rank (hW₀W₁.trans hW₁V₁) hk hCsub hdet hCW₀ hDm hr₀m h0D
      hr₀f hdomr₀ hr₀ω hnode
    have hz_eq : val H₁ (pullName
        (treeProdPoset (T.order (n + k)) (T.order 0) (T.forget 0 (n + k)) π_name
          (proj0_cast T.toStrongThetaTower (n + k)) hπn hlev) (T.order (n + k))
        (treeProdFstGraph (T.order (n + k)) (T.order 0) (T.forget 0 (n + k)) π_name
          (proj0_cast T.toStrongThetaTower (n + k)) hπn hlev)
        (T.z_name (n + k))) = val (treeFst H₁) (T.z_name (n + k)) := by
      rw [val_pullName
        (P := treeProdPoset (T.order (n + k)) (T.order 0) (T.forget 0 (n + k)) π_name
          (proj0_cast T.toStrongThetaTower (n + k)) hπn hlev)
        (P₀ := T.order (n + k))
        (g₀ := treeProdFstGraph (T.order (n + k)) (T.order 0) (T.forget 0 (n + k)) π_name
          (proj0_cast T.toStrongThetaTower (n + k)) hπn hlev) hH₁ (T.z_isName (n + k)).isName,
        projImage_treeProdFst_eq_treeFst _ hπn hlev hH₁]
    rw [hz_eq]
    have hdz : dropFirst n k (val (treeFst H₁) (T.z_name (n + k))) ∈
        tuples (M.extend (T.order (n + k)) hG₁).carrier
          (cantorRealsIn (M.extend (T.order (n + k)) hG₁).carrier) (zfNat k) :=
      (mem_tuples cantorRealsIn_mem hk).mpr
        (tuple_func fun i ↦ apply_mem_codomain
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp
            (T.z_mem_tuples (n + k) (treeFst H₁) hG₁))
          (index_mem (Fin.natAdd n i)))
    rw [← evalCodeOn_abs hW₁V₁ hdz he1 he2]
    exact hfalse
  code_pos_mem_quotient n k H₀ hH₀ C B hCm hev hpos := by
    let Ts := T.toStrongThetaTower.tree_step T.X_mem hcomp hπn hlev hTall
    have hG₀ := treeProd_fst_generic (hπ₀ := proj0_cast T.toStrongThetaTower n)
      (hπn := hπn) (hlev := hlev) hH₀
    have hK₀ := treeProd_snd_generic (hπ₀ := proj0_cast T.toStrongThetaTower n)
      (hπn := hπn) (hlev := hlev) (T.ccc n) hH₀
    have hG₀₀ := projImage_generic (proj0_cast T.toStrongThetaTower n) hG₀
    let L₀ := (hlev _ hG₀₀).lift_of_height
      (projImage_ext_sub (proj0_cast T.toStrongThetaTower n) hG₀)
      (.inl (ccc_aleph1In_eq M (T.order n) (T.ccc n) hG₀).symm)
    have hV₀eq := treeProd_extension (hπ₀ := proj0_cast T.toStrongThetaTower n)
      (hπn := hπn) (hlev := hlev) (T.ccc n) hH₀
    have hfix₀ : FixedCounts (M.extend (T.order n) hG₀).carrier
        (M.extend (Ts.order n) hH₀).carrier := by
      have hf := (hTall n (treeFst H₀) hG₀ L₀).fixed hK₀
      exact ⟨hV₀eq.symm ▸ hf.sub,
        fun A hA Y hY hYA hYc ↦ hf.old A hA Y (hV₀eq ▸ hY) hYA (hV₀eq ▸ hYc)⟩
    have hsubMW₀ := subset_genericExtension (T.order n) hG₀.one_mem
    have hk := zfNat_mem_omega.{u} k
    obtain ⟨hCW₀, hev₀, -⟩ := hasEval_of_fixedCounts hfix₀ (hsubMW₀ T.X_mem) hk hCm hev
    obtain ⟨hCsub, hdet, E, hEm, α, -, r, hrm, hce, hd0, -⟩ := id hev₀
    obtain ⟨D, hDm, hD, r₀, hr₀m, hr₀f, hdomr₀, hr₀ω, hnode⟩ :=
      exists_aleph1_rank_of_fixedCounts ⟨fun _ h ↦ h, fun _ _ _ h _ _ ↦ h⟩ hk hCW₀ hEm hrm hce
        hdet hCsub
    have h0D : (∅ : ZFSet.{u}) ∈ D := hD.symm ▸ hd0
    have hpos₀ : Positive (M.extend (T.order n) hG₀).carrier X (zfNat k) B :=
      (hfix₀.positive_iff (hsubMW₀ T.X_mem) hk).mp hpos
    obtain ⟨rq, hrqQC, hrq⟩ := T.code_pos_mem_quotient n k (treeFst H₀) hG₀ C B hCW₀ hev₀ hpos₀
    obtain ⟨hrqQ, hrq0⟩ := (mem_quotientCarrier (hπ := T.proj n k) hG₀).mp hrqQC
    have hπS := hasProjection_treeProd_left (T.proj n k) (proj0_cast T.toStrongThetaTower (n + k))
      (proj0_cast T.toStrongThetaTower n) (fun q hq ↦ hcomp n k q hq) hπn hlev
    have hpair_QC : ZFSet.pair rq ∅ ∈ quotientCarrier (Ts.order n) (Ts.order (n + k))
        (Ts.forget n k) H₀ := by
      refine (mem_quotientCarrier (hπ := hπS) hH₀).mpr
        ⟨mem_treeProd_iff.mpr ⟨hrqQ, ZFSet.mem_insert ∅ _⟩, ?_⟩
      have happL : apply (treeProdLeftGraph (T.order n) (T.order (n + k)) (T.order 0)
          (T.forget n k) (T.forget 0 (n + k)) (T.forget 0 n) π_name
          (proj0_cast T.toStrongThetaTower (n + k)) (proj0_cast T.toStrongThetaTower n)
          hπn hlev) (ZFSet.pair rq ∅) =
          ZFSet.pair (apply (T.forget n k) rq) ∅ :=
        apply_eq_of_mem (isFunction_of_isFunc hπS.func)
          (Filling.pair_mem_pairSep.mpr
            ⟨mem_treeProd_iff.mpr ⟨hrqQ, ZFSet.mem_insert ∅ _⟩,
              mem_treeProd_iff.mpr ⟨apply_mem_codomain (T.proj n k).func hrqQ,
                ZFSet.mem_insert ∅ _⟩,
              rq, hrqQ, ∅, ZFSet.mem_insert ∅ _, rfl, rfl⟩)
      change apply (treeProdLeftGraph _ _ _ _ _ _ _ _ _ _ _) _ ∈ H₀
      rw [happL]
      obtain ⟨s₀, hs₀⟩ := hrq0
      have hs₀TD := (ZFSet.pair_mem_prod.mp (hH₀.subset hs₀)).2
      exact hH₀.upward hs₀
        ((mem_treeProd_iff (hπ₀ := proj0_cast T.toStrongThetaTower n)
          (hπn := hπn) (hlev := hlev)).mpr
          ⟨apply_mem_codomain (T.proj n k).func hrqQ, ZFSet.mem_insert ∅ _⟩)
        ((treeProd_le_iff (hπ₀ := proj0_cast T.toStrongThetaTower n)
          (hπn := hπn) (hlev := hlev)).mpr ⟨apply_mem_codomain (T.proj n k).func hrqQ, hs₀TD,
          apply_mem_codomain (T.proj n k).func hrqQ, ZFSet.mem_insert ∅ _,
          (T.order n).le_refl _ (apply_mem_codomain (T.proj n k).func hrqQ), .inl rfl⟩)
    refine ⟨ZFSet.pair rq ∅, hpair_QC, fun H₁ hH₁ hpairH₁ hproj ↦ ?_⟩
    have hG₁ := treeProd_fst_generic (hπ₀ := proj0_cast T.toStrongThetaTower (n + k))
      (hπn := hπn) (hlev := hlev) hH₁
    have hproj_fst : projImage (T.order n) (T.forget n k) (treeFst H₁) = treeFst H₀ := by
      have hcomm := treeFst_projImage_left (T.proj n k) (proj0_cast T.toStrongThetaTower (n + k))
        (proj0_cast T.toStrongThetaTower n) (fun q hq ↦ hcomp n k q hq) hπn hlev hH₁
      rw [← hcomm]
      exact congrArg treeFst hproj
    have hev₁ := hrq (treeFst H₁) hG₁ ⟨∅, hpairH₁⟩ hproj_fst
    have hW₀W₁ : (M.extend (T.order n) hG₀).carrier ⊆ (M.extend (T.order (n + k)) hG₁).carrier :=
      fun x hx ↦ projImage_ext_sub (T.proj n k) hG₁ (by
        change x ∈ genericExtension _ _ _ at hx ⊢
        rwa [hproj_fst])
    have hW₁V₁ : (M.extend (T.order (n + k)) hG₁).carrier ⊆
        (M.extend (Ts.order (n + k)) hH₁).carrier := fun x hx ↦
      projImage_ext_sub (hasProjection_treeProdFst
        (proj0_cast T.toStrongThetaTower (n + k)) hπn hlev) hH₁ (by
        change x ∈ genericExtension _ _ _ at hx ⊢
        rwa [projImage_treeProdFst_eq_treeFst _ hπn hlev hH₁])
    have he1 := hasEval_cantor_of_rank hW₀W₁ hk hCsub hdet hCW₀ hDm hr₀m h0D hr₀f hdomr₀ hr₀ω hnode
    have he2 := hasEval_cantor_of_rank (hW₀W₁.trans hW₁V₁) hk hCsub hdet hCW₀ hDm hr₀m h0D
      hr₀f hdomr₀ hr₀ω hnode
    have hz_eq : val H₁ (pullName
        (treeProdPoset (T.order (n + k)) (T.order 0) (T.forget 0 (n + k)) π_name
          (proj0_cast T.toStrongThetaTower (n + k)) hπn hlev) (T.order (n + k))
        (treeProdFstGraph (T.order (n + k)) (T.order 0) (T.forget 0 (n + k)) π_name
          (proj0_cast T.toStrongThetaTower (n + k)) hπn hlev)
        (T.z_name (n + k))) = val (treeFst H₁) (T.z_name (n + k)) := by
      rw [val_pullName
        (P := treeProdPoset (T.order (n + k)) (T.order 0) (T.forget 0 (n + k)) π_name
          (proj0_cast T.toStrongThetaTower (n + k)) hπn hlev)
        (P₀ := T.order (n + k))
        (g₀ := treeProdFstGraph (T.order (n + k)) (T.order 0) (T.forget 0 (n + k)) π_name
          (proj0_cast T.toStrongThetaTower (n + k)) hπn hlev) hH₁ (T.z_isName (n + k)).isName,
        projImage_treeProdFst_eq_treeFst _ hπn hlev hH₁]
    rw [hz_eq]
    have hdz : dropFirst n k (val (treeFst H₁) (T.z_name (n + k))) ∈
        tuples (M.extend (T.order (n + k)) hG₁).carrier
          (cantorRealsIn (M.extend (T.order (n + k)) hG₁).carrier) (zfNat k) :=
      (mem_tuples cantorRealsIn_mem hk).mpr
        (tuple_func fun i ↦ apply_mem_codomain
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp
            (T.z_mem_tuples (n + k) (treeFst H₁) hG₁))
          (index_mem (Fin.natAdd n i)))
    exact (evalCodeOn_abs hW₁V₁ hdz he1 he2).mp hev₁

end TopologyByExample.Forcing.CaptureTheta
