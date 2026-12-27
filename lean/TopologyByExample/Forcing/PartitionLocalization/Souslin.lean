/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionLocalization.Model
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# The poset of fat trees preserves Souslin trees

Every named dense upward closed subset of a Souslin tree contains, below a condition obtained by
fusion, all nodes above a countable level. The proof is the one for wide trees: a node of the
Souslin tree of large height settles which nodes of a given tree have fat trees above them which
force it into the named set at a finite level.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionLocalization

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different CreatureQSet
open CreatureQSet.Params PartitionTight ProperIteration

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {E S T U a p q s t x : ZFSet.{u}} {k m n : ℕ}

variable (D) in
/-- The good nodes for the trees forcing `x` into the set named by `E`. -/
private def GoodAt (V : Set ZFSet.{u}) (E x T k s : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, IsFat D V U ∧ U ⊆ T ∧ s ∈ U ∧ (∀ t ∈ U, t ⊆ s ∨ s ⊆ t) ∧
    (∀ t ∈ U, s ⊆ t → ∃ O ∈ V, ZFSet.pair (dom t) (ZFSet.pair k O) ∈ D.β ∧
      ∀ d ∈ O, snoc t d ∈ U) ∧
    ∃ h ∈ ZFSet.omega.{u}, ∀ t ∈ U, h ⊆ dom t → ZFSet.pair (subtreeAt U t) x ∈ E

variable (D) in
/-- The trees forcing `x` into the set named by `E`. -/
private def at_ (V : Set ZFSet.{u}) [TransitiveModel V] (E x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ZFSet.pair a x ∈ E) (fats D V)

private theorem goodAt_iff (hMV : M ⊆ V) :
    GoodAt D V E x T (zfNat k) s ↔ Good D V (at_ D V E x) T k s := by
  constructor
  · rintro ⟨U, -, hU, h₁, h₂, h₃, h₄, h, hh, h₅⟩
    obtain ⟨h, rfl⟩ := mem_omega_iff.mp hh
    exact ⟨U, h, hU, h₁, h₂, h₃, fun t ht hst ↦ (spl_iff hMV hU.tree ht).mpr (h₄ t ht hst),
      fun t ht hl ↦ ZFSet.mem_sep.mpr ⟨(mem_fats hMV).mpr (hU.cone ht),
        h₅ t ht ((le_lh (hU.seq ht)).mpr hl)⟩⟩
  · rintro ⟨U, h, hU, h₁, h₂, h₃, h₄, h₅⟩
    exact ⟨U, hU.mem, hU, h₁, h₂, h₃, fun t ht hst ↦ (spl_iff hMV hU.tree ht).mp (h₄ t ht hst), _,
      zfNat_mem_omega h, fun t ht hl ↦
        (ZFSet.mem_sep.mp (h₅ t ht ((le_lh (hU.seq ht)).mp hl))).2⟩

variable (D) in
/-- The node `x` settles which nodes of `T` are good. -/
private def Settled (V : Set ZFSet.{u}) (E S T k x : ZFSet.{u}) : Prop :=
  ∀ t ∈ T, GoodAt D V E x T k t ∨ ∀ y ∈ S, x ⊆ y → ¬ GoodAt D V E y T k t

private theorem definable_goodAt (hMV : M ⊆ V) (hE : E ∈ V) (hT : T ∈ V) (k : ℕ) :
    Definable2 V fun t x ↦ GoodAt D V E x T (zfNat k) t := by
  have hw := definable_isFat (D := D) hMV
  have hβ := hMV D.β_mem
  have hkV : zfNat.{u} k ∈ V := zfNat_mem k
  unfold GoodAt
  zfdef [hw, definable_snoc, DefTerm.subtreeAt (.var _) (.var _)]
  exact fun a ha b hb ↦ snoc_mem_model a ha b hb

private theorem exists_settled_level {Q : ForcingPoset V} (hMV : M ⊆ V) (hS : S ∈ V)
    (hST : IsBinarySouslinTreeIn V S) (hE : Marks Q p S E) (hT : IsFat D V T) (k : ℕ) :
    ∃ γ ∈ aleph1In V, ∀ x ∈ S, γ ⊆ dom x → Settled D V E S T (zfNat k) x := by
  have hTm := hT.mem
  have hd := definable_goodAt (D := D) hMV hE.mem hTm k
  have hup {x y t} (hy : y ∈ S) (hxy : x ⊆ y) (h : GoodAt D V E x T (zfNat k) t) :
      GoodAt D V E y T (zfNat k) t := by
    obtain ⟨U, hUm, hU, h₁, h₂, h₃, h₄, h, hh, h₅⟩ := h
    exact ⟨U, hUm, hU, h₁, h₂, h₃, h₄, h, hh, fun t ht hl ↦ hE.up _ _ _ hy (h₅ t ht hl) hxy⟩
  refine hST.exists_level hS (by unfold Settled; zfdef [hd]) (fun y _ z hz hyz h t ht ↦ ?_)
    fun x hx ↦ ?_
  · exact (h t ht).imp (hup hz hyz) fun h w hw hzw ↦ h w hw fun _ hx ↦ hzw (hyz hx)
  · obtain ⟨y, hy, hxy, h⟩ := hST.exists_settling hS hTm
      (isCountableIn_of_subset hTm (finSeqs_mem_of_mem omega_mem) (fun _ h ↦ hT.seq h)
        isCountableIn_finSeqs_omega) hd (fun t _ y _ z hz hyz h ↦ hup hz hyz h) hx
    exact ⟨y, hy, hxy, h⟩

end

variable {M N : CTM.{u}} {D : Params M.carrier} {E S T p : ZFSet.{u}}

/-- A named dense upward closed set can be decided on a whole level by a fat tree. -/
theorem fatPoset_exists_bounded (hMN : M.carrier ⊆ N.carrier) (hS : S ∈ N.carrier)
    (hST : IsBinarySouslinTreeIn N.carrier S) (hE : Marks (fatPoset D hMN) p S E)
    (hp : p ∈ (fatPoset D hMN).P) :
    ∃ q, (fatPoset D hMN).Le q p ∧ ∃ γ ∈ aleph1In N.carrier,
      Bounded (fatPoset D hMN) S E q γ := by
  have hP := (fatPoset D hMN).P_mem
  have hEm := hE.mem
  have hpV : p ∈ N.carrier := trans hP hp
  have hpf := (mem_fats hMN).mp hp
  have h1M := aleph1In_mem (M := N.carrier)
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hF := hMN D.full_mem
  obtain ⟨C, hC, hnodes⟩ := exists_nodeList N hS hST
  obtain ⟨A, hA, hcA⟩ := code_sections (V := N.carrier)
    (domains := [(fatPoset D hMN).P, ZFSet.omega]) h1M (by simp [hP, hω])
    (R := fun ν ↦ ∀ x ∈ S, ν 0 ⊆ dom x → Settled D N.carrier E S (ν 1) (ν 2) x) (by
      have hw := definable_isFat (D := D) hMN
      have hβ := hMN D.β_mem
      unfold Settled GoodAt
      zfdef [hw, definable_snoc, DefTerm.subtreeAt (.var _) (.var _)]
      all_goals exact fun a ha b hb ↦ snoc_mem_model a ha b hb)
  obtain ⟨θ, N', hm, hN⟩ := exists_model (V := N.carrier)
    (xs := [primSet, D.full, lenSet D, famSet D, bigSet D, (fatPoset D hMN).P,
      (fatPoset D hMN).le, p, C, A, E]) (by
      simp [primSet_mem, hF, hMN (lenSet_mem D), hMN (famSet_mem D), hMN (bigSet_mem D), hP,
        (fatPoset D hMN).le_mem, hpV, hC, hA, hEm])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hN
  obtain ⟨hprim, hFN, hlen, hfam, hbig, hPN, hlN, hpN, hCN, hAN, hEN⟩ := hN
  have har : ArithModel N.carrier θ N' := ⟨hm, hprim⟩
  have hne := har.nonempty
  have hωN := har.omega
  obtain ⟨hL, hK, -, -⟩ := mem_submodel hMN har hPN hlN ⟨hFN, hlen, hfam, hbig⟩
  obtain ⟨δ, e, hLi⟩ := hnodes θ N' hm hCN
  replace hcA := hcA θ N' hm hAN
  have hNV := hm.elem.1
  have he := hLi.mem
  have hef := isFunction_of_isFunc hLi.func
  let B := ZFSet.sep (fun S ↦ S ∈ N' ∧ S ⊆ p) (fats D N.carrier)
  have hB : B ∈ N.carrier := sep_mem_of_definable (by zfdef) hP
  have hBi {R : ZFSet.{u}} : R ∈ B ↔ IsFat D N.carrier R ∧ R ∈ N' ∧ R ⊆ p := by
    rw [ZFSet.mem_sep, mem_fats hMN]
  let R := ZFSet.pairSep (fun n R ↦ ∃ l ∈ ZFSet.omega.{u}, ∀ t ∈ R, l ⊆ dom t →
    ∃ x ∈ S, ZFSet.pair n x ∈ e ∧ ZFSet.pair (subtreeAt R t) x ∈ E) ZFSet.omega B
  have hR : R ∈ N.carrier := by
    refine pairSep_mem ?_ hω hB
    zfdef
    exact .subtreeAt (.var _) (.var _)
  obtain ⟨q, hq, hqp, h⟩ := exists_fusion (D := D) (p := p) hMN hB (fun R hR ↦ (hBi.mp hR).1) hR
    (hBi.mpr ⟨hpf, hpN, fun _ h ↦ h⟩) 0 fun i T hT m ↦ by
      obtain ⟨hT, hTN, hTp⟩ := hBi.mp hT
      have hmN := har.nat m
      obtain ⟨γ, hγN, hγ⟩ := hm.pick (hcA [T, zfNat m] (.cons ⟨hTN, (mem_fats hMN).mpr hT⟩
        (.cons ⟨hmN, zfNat_mem_omega m⟩ .nil))) (by
          obtain ⟨γ, hγ, h⟩ := exists_settled_level hMN hS hST hE hT m
          exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
      obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨a, haN, haS, hae, hγa⟩ := hLi.low γ hγN hγ1 i
      replace hγ : Settled D N.carrier E S T (zfNat m) a := hγ a haS hγa
      have haV := hm.trans haN
      have hat : at_ D N.carrier E a ∈ N.carrier := sep_mem_of_definable (by zfdef) hP
      obtain ⟨U, h, hU⟩ := exists_reduced (𝒟 := at_ D N.carrier E a) (k := m)
        (m := level D m T) hMN hat hT (isBound_level hT m).2 fun R hR hRT l ↦ by
          obtain ⟨r, hr, y, hy, hay, hry⟩ := hE.dense R ((fatPoset_le hMN).mpr
            ⟨hR, hpf, fun _ h ↦ hTp (hRT h)⟩) a haS
          obtain ⟨hrw, -, hrR⟩ := (fatPoset_le hMN).mp hr
          obtain ⟨t, ht, hl, hg⟩ := good_of_mem (𝒟 := at_ D N.carrier E y) hrw
            (fun _ h ↦ hRT (hrR h)) (fun b hb hbr ↦ ZFSet.mem_sep.mpr ⟨(mem_fats hMN).mpr hb,
              hE.down _ _ _ hry ((fatPoset_le hMN).mpr ⟨hb, hrw, hbr⟩)⟩) m l
          refine ⟨t, hrR ht, hl, (goodAt_iff hMN).mp
            ((hγ t (hRT (hrR ht))).resolve_right fun h ↦ ?_)⟩
          exact h y hy hay ((goodAt_iff hMN).mpr hg)
      -- Such a tree exists in the submodel.
      obtain ⟨U', hU'N, hU'⟩ := hm.pick (sep_mem_model hm hPN (R := fun U ↦
        ZFSet.pair (zfNat m) (ZFSet.pair U T) ∈ orders D hMN ∧ ∃ l ∈ ZFSet.omega.{u}, ∀ t ∈ U,
          (∀ i ∈ l, ZFSet.pair i t ∈ lenSet D) → ∃ c ∈ (fatPoset D hMN).P,
            ZFSet.pair t (ZFSet.pair c U) ∈ cones D hMN ∧ ZFSet.pair c a ∈ E) (by bdef hne))
        ⟨U, ZFSet.mem_sep.mpr ⟨(mem_fats hMN).mpr hU.fat, (mem_orders hMN).mpr
          ⟨hU.fat, hT, hU.sub, hU.low, hU.thick⟩, _, zfNat_mem_omega h, fun t ht hl ↦
            ⟨subtreeAt U t, (mem_fats hMN).mpr (hU.fat.cone ht), (mem_cones hMN).mpr
              ⟨hU.fat.tree.sub ht, hU.fat.cone ht, hU.fat, rfl⟩, (ZFSet.mem_sep.mp (hU.hit t ht
                ((forall_len (hU.fat.tree.sub ht)).mp hl))).2⟩⟩⟩
      obtain ⟨hU'P, hUT, l, hl, hUl⟩ := ZFSet.mem_sep.mp hU'
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      obtain ⟨hU'f, -, hUT⟩ := (mem_orders hMN).mp hUT
      have hU'B : U' ∈ B := hBi.mpr ⟨hU'f, hU'N, fun _ h ↦ hTp (hUT.sub h)⟩
      refine ⟨U', hU'B, hUT, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega i, U', hU'B, rfl, _,
        zfNat_mem_omega l, fun t ht hlt ↦ ?_⟩⟩
      obtain ⟨c, -, hc, hca⟩ := hUl t ht ((forall_len (hU'f.tree.sub ht)).mpr
        ((le_lh (hU'f.seq ht)).mp hlt))
      obtain rfl := ((mem_cones hMN).mp hc).2.2.2
      have heS := apply_mem_codomain hLi.func (zfNat_mem_omega i)
      exact ⟨_, heS, pair_apply_mem hef ((dom_eq_of_isFunc hLi.func).symm ▸ zfNat_mem_omega i),
        hE.up _ _ _ heS hca hae⟩
  refine ⟨q, (fatPoset_le hMN).mpr ⟨hq, hpf, hqp.sub⟩, δ, hLi.level, hLi.bounded hE
    fun i s hs ↦ ?_⟩
  obtain ⟨U, hU, hqU, hUR⟩ := h i
  have hUf := (hBi.mp hU).1
  obtain ⟨_, -, _, -, he', l, hl, h⟩ := ZFSet.mem_pairSep.mp hUR
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  obtain ⟨hsf, -, hsq⟩ := (fatPoset_le hMN).mp hs
  have hsU : s ⊆ U := fun _ h ↦ hqU (hsq h)
  obtain ⟨t, ht, htl, h1, h2, h3⟩ := exists_common hsf hsU l
  obtain ⟨x, -, hx, hxE⟩ := h t ht ((le_lh (hUf.seq ht)).mpr htl.ge)
  exact ⟨_, (fatPoset_le hMN).mpr ⟨h1, hsf, h2⟩, hE.down _ _ _ (apply_eq_of_mem hef hx ▸ hxE)
    ((fatPoset_le hMN).mpr ⟨h1, hUf.cone ht, h3⟩)⟩

/-- **The poset of fat trees preserves Souslin trees.** -/
theorem fatPoset_souslin (hMN : M.carrier ⊆ N.carrier) : PreservesSouslin N (fatPoset D hMN) :=
  fun _ hG _ hS hST ↦
    souslin_of_bounded N hG hS hST (proper_preserves_aleph1 N _ (fatPoset_isProper hMN) hG)
      fun _ _ hE hp ↦ fatPoset_exists_bounded hMN hS hST hE hp

end TopologyByExample.Forcing.PartitionLocalization
