/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Common
public import TopologyByExample.Forcing.IndependentSplitting.Extension
public import TopologyByExample.Forcing.HechlerQSet.Poset
public import TopologyByExample.Forcing.HitSystems.PointHits
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Miller.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerIteration.Reals

/-!
# Posets with stems keep systems which are hit by single points

We consider posets whose conditions consist of a finite sequence of natural numbers, the stem, and a
promise, such that two conditions with the same stem have a common extension with this stem. Divide
the stems into good and bad ones such that each infinite set of good successors of a bad stem has an
infinite subset which is excluded by one promise. Suppose that then each bad stem has a promise
which allows only bad stems. Such a poset keeps the dense systems of neighbourhoods on `ω₁` which
are hit by single points. Hechler forcing and the posets which avoid the ideal given by a family of
sets of natural numbers are of this kind.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit Hechler IndependentSplitting

/-- The relation `R` on `O` is a copy of a poset of pairs of a stem and a member of `F`, with the
order `L`, in which promises can exclude the good successors of bad stems. -/
structure IsStemCopy (N : Set ZFSet.{u}) [TransitiveModel N]
    (L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (F R O e : ZFSet.{u}) : Prop where
  F_mem : F ∈ N
  e_mem : e ∈ N
  total : ∀ ξ ∈ O, ∃ s ∈ FS.{u}, ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e
  surj : ∀ s ∈ FS.{u}, ∀ φ ∈ F, ∃ ξ ∈ O, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e
  le_iff : ∀ ξ ∈ O, ∀ η ∈ O, ∀ s ∈ FS.{u}, ∀ t ∈ FS.{u}, ∀ φ ∈ F, ∀ ψ ∈ F,
    ZFSet.pair ξ (ZFSet.pair s φ) ∈ e → ZFSet.pair η (ZFSet.pair t ψ) ∈ e →
      (ZFSet.pair ξ η ∈ R ↔ L s φ t ψ)
  upper : ∀ φ ∈ F, ∀ ψ ∈ F, ∃ χ ∈ F, ∀ t ∈ FS.{u}, L t χ t φ ∧ L t χ t ψ
  exclude : ∀ Good : ZFSet.{u} → Prop, Definable1 N Good →
    (∀ u ∈ FS.{u}, ¬ Good u → ∀ D ∈ N, D ⊆ ZFSet.omega.{u} → Often (· ∈ D) →
      (∀ k ∈ D, Good (snoc u k)) → ∃ D' ∈ N, D' ⊆ D ∧ Often (· ∈ D') ∧
        ∃ φ ∈ F, ∀ k ∈ D', ¬ L (snoc u k) φ u φ) →
    ∀ s ∈ FS.{u}, ¬ Good s → ∃ φ ∈ F, ∀ t ∈ FS.{u}, ∀ χ ∈ F, L t χ s φ → ¬ Good t

section Copies

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B S R O e : ZFSet.{u}}

private theorem definable_snoc : Definable3 N fun u k v ↦ v = snoc u k :=
  ((PureDelta0.isSnoc 0 1 2).toDefinable3 (M := N) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl

/-- If no step from a bad stem to a good stem is allowed, then all stems which are reached are
bad. -/
private theorem bad_of_steps {Good : ZFSet.{u} → Prop} {W : ZFSet.{u} → ZFSet.{u} → Prop}
    {s t : ZFSet.{u}} (hs : s ∈ FS.{u}) (hno : ¬ Good s) (ht : t ∈ FS.{u})
    (hW : ∀ u ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, ¬ Good u → W u k → ¬ Good (snoc u k)) :
    s ⊆ t → (∀ u ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, s ⊆ u → snoc u k ⊆ t → W u k) → ¬ Good t := by
  induction ht using finSeqs_induction with
  | h0 =>
    intro hst _
    rwa [← ZFSet.ext fun x ↦ ⟨fun hx ↦ hst hx, fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩]
  | hs r hr k hk ih =>
    intro hst hv
    rcases (subset_snoc_iff hs hr hk).mp hst with rfl | hsr
    · exact hno
    · exact hW r hr k hk (ih hsr fun u hu j hj hsu hur ↦ hv u hu j hj hsu
        (hur.trans (subset_snoc _ _))) (hv r hr k hk hsr fun _ h ↦ h)

/-- The posets which avoid an ideal are of this kind. -/
theorem _root_.TopologyByExample.Forcing.Avoid.IsCopy.isStemCopy (hB : B ∈ N) (hS : S ∈ N)
    (he : e ∈ N) (h : Avoid.IsCopy (Avoid.small N B S) R O e) :
    IsStemCopy N Avoid.ALe (Avoid.small N B S) R O e where
  F_mem := Avoid.small_mem hB hS
  e_mem := he
  total := h.total
  surj := h.surj
  le_iff := h.le_iff
  upper φ hφ ψ hψ := ⟨_, Avoid.union_small hφ hψ, fun t _ ↦
    ⟨.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      .of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩
  exclude Good hG hex s hs hno := by
    have hw : ZFSet.omega.{u} ∈ N := omega_mem
    have hF : FS.{u} ∈ N := FS_mem
    have hsn := definable_snoc (N := N)
    let P (u k : ZFSet.{u}) : Prop := ¬ Good u ∧ ∃ v ∈ FS.{u}, v = snoc u k ∧ Good v
    have hP : Definable2 N P := by unfold P; zfdef [hG, hsn]
    let φ := ZFSet.pairSep P FS ZFSet.omega
    have hm {u k : ZFSet.{u}} : ZFSet.pair u k ∈ φ ↔ u ∈ FS.{u} ∧ k ∈ ZFSet.omega.{u} ∧ P u k :=
      TreePoset.pair_mem_sep
    have hφ : φ ∈ Avoid.small N B S := by
      refine Avoid.mem_small.mpr ⟨pairSep_mem hP hF hw, fun z hz ↦ ?_,
        fun u hu D hD hDw hDo hDφ ↦ ?_⟩
      · obtain ⟨u, hu, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hu, hk⟩
      by_cases hDe : ∃ k, k ∈ D
      · obtain ⟨k₀, hk₀⟩ := hDe
        obtain ⟨D', hD', hD'D, hD'o, ψ, hψ, hno'⟩ := hex u hu (hm.mp (hDφ k₀ hk₀)).2.2.1 D hD hDw
          hDo fun k hk ↦ by
            obtain ⟨-, -, -, v, -, rfl, hv⟩ := hm.mp (hDφ k hk)
            exact hv
        refine ((Avoid.mem_small.mp hψ).2.2 u hu D' hD' (hD'D.trans hDw) hD'o fun k hk ↦ ?_).mono
          fun k hk ↦ hD'D hk
        by_contra hn
        exact hno' k hk (.step hu (hDw (hD'D hk)) hn)
      · obtain ⟨k, -, -, hk⟩ := hDo ∅ ZFSet.omega_zero
        exact (hDe ⟨k, hk⟩).elim
    refine ⟨φ, hφ, fun t ht χ _ hle ↦ bad_of_steps (W := fun u k ↦ ZFSet.pair u k ∉ φ) hs hno ht
      (fun u hu k hk hu' hW hg ↦ hW (hm.mpr ⟨hu, hk, hu', _, snoc_mem_finSeqs hu hk, rfl, hg⟩))
        hle.1 hle.2.2⟩

/-- Hechler forcing is of this kind. -/
theorem _root_.TopologyByExample.Forcing.Hechler.IsCopy.isStemCopy (he : e ∈ N)
    (h : Hechler.IsCopy N R O e) :
    IsStemCopy N HLe (funsIn N FS.{u} ZFSet.omega.{u}) R O e where
  F_mem := funsIn_mem FS_mem omega_mem
  e_mem := he
  total := h.total
  surj := h.surj
  le_iff := h.le_iff
  upper φ hφ ψ hψ := by
    obtain ⟨χ, hχ, hle⟩ := exists_upper hφ hψ
    exact ⟨χ, hχ, fun t _ ↦ ⟨.of_values fun u hu ↦ (hle u hu).1, .of_values fun u hu ↦
      (hle u hu).2⟩⟩
  exclude Good hG hex s hs hno := by
    have hw : ZFSet.omega.{u} ∈ N := omega_mem
    have hF : FS.{u} ∈ N := FS_mem
    have hsn := definable_snoc (N := N)
    let P (u m : ZFSet.{u}) : Prop := ¬ Good u → ∀ k ∈ ZFSet.omega.{u}, ∀ v ∈ FS.{u},
      v = snoc u k → Good v → k ∈ m
    obtain ⟨φ, hφ, hφf, hφP⟩ := exists_selector_of_definable hF hw (P := P)
      (by unfold P; zfdef [hG, hsn]) fun u hu ↦ by
        by_cases hg : Good u
        · exact ⟨_, ZFSet.omega_zero, fun h ↦ (h hg).elim⟩
        by_contra! hN
        have huN := trans hF hu
        let D := ZFSet.sep (fun k ↦ ∃ v ∈ FS.{u}, v = snoc u k ∧ Good v) ZFSet.omega
        have hD : D ∈ N := sep_mem_of_definable (by zfdef [hG, hsn]) hw
        obtain ⟨D', -, hD'D, hD'o, ψ, hψ, hno'⟩ := hex u hu hg D hD ZFSet.sep_subset
          (fun i hi ↦ by
            have h' := hN _ (ZFSet.omega_succ hi)
            simp only [P, not_forall] at h'
            obtain ⟨-, k, hk, v, hvF, hv, hgv, hki⟩ := h'
            refine ⟨k, hk, ?_, ZFSet.mem_sep.mpr ⟨hk, v, hvF, hv, hgv⟩⟩
            rcases (isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hi) with
              h' | rfl | h'
            · exact (hki (ZFSet.mem_insert_of_mem _ h')).elim
            · exact (hki (ZFSet.mem_insert _ _)).elim
            · exact h') fun k hk ↦ by
              obtain ⟨-, v, -, rfl, hv⟩ := ZFSet.mem_sep.mp hk
              exact hv
        obtain ⟨k, hk, hik, hkD⟩ := hD'o _ (apply_mem_codomain ((mem_funsIn hF hw).mp hψ).2 hu)
        exact hno' k hkD (.step hu hk ((isOrdinal_omega.mem hk).isTransitive _ hik))
    refine ⟨φ, (mem_funsIn hF hw).mpr ⟨hφ, hφf⟩, fun t ht χ _ hle ↦ bad_of_steps
      (W := fun u k ↦ apply φ u ⊆ k) hs hno ht (fun u hu k hk hu' hW hg ↦ ZFSet.mem_irrefl k
        (hW (hφP u hu hu' k hk _ (snoc_mem_finSeqs hu hk) rfl hg))) hle.1 hle.2.2⟩

end Copies

section Step

variable {V : Set ZFSet.{u}} [TransitiveModel V] {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} →
  ZFSet.{u} → Prop} {F R O e T c s : ZFSet.{u}} {D : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The point `x` is a limit at the stem `s` of the points related by `D` to conditions. -/
private def Lim (V : Set ZFSet.{u}) [TransitiveModel V] (F R O e T : ZFSet.{u})
    (D : ZFSet.{u} → ZFSet.{u} → Prop) (s x : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ φ ∈ F, ∀ p ∈ O, ZFSet.pair p (ZFSet.pair s φ) ∈ e →
    ∃ q ∈ O, ZFSet.pair q p ∈ R ∧ ∃ y ∈ aleph1In V, Nb T x n y ∧ D q y

private theorem definable_lim (hF : F ∈ V) (hR : R ∈ V) (hO : O ∈ V) (he : e ∈ V) (hT : T ∈ V)
    (hD : Definable2 V D) : Definable2 V (Lim V F R O e T D) := by
  have hnb : Definable3 V (Nb T) := definable_nb hT
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hW := aleph1In_mem (M := V)
  unfold Lim
  zfdef [hnb, hD]

/-- **Stems.** If below all conditions there are points outside a finite union of sets of the
system, then each stem has limits outside it. -/
private theorem exists_lim (hC : IsStemCopy V L F R O e) (hR : R ∈ V) (hO : O ∈ V)
    (htr : ∀ p ∈ O, ∀ q ∈ O, ∀ r ∈ O, ZFSet.pair p q ∈ R → ZFSet.pair q r ∈ R →
      ZFSet.pair p r ∈ R)
    (h : IsDenseSystemIn V T) (hcp : IsCompactIn V T) (hT : T ∈ V) (hD : Definable2 V D)
    (hdown : ∀ p ∈ O, ∀ q ∈ O, ∀ y, ZFSet.pair q p ∈ R → D p y → D q y) (hc : c ∈ codes V)
    (hl : ∀ r ∈ O, ∃ q ∈ O, ZFSet.pair q r ∈ R ∧ ∃ y ∈ aleph1In V, ¬ Cov V T c y ∧ D q y)
    (hs : s ∈ FS.{u}) : ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ Lim V F R O e T D s x := by
  have hF : FS.{u} ∈ V := FS_mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hW := aleph1In_mem (M := V)
  have hcV := trans codes_mem hc
  have hsl := definable_lim hC.F_mem hR hO hC.e_mem hT hD
  have hcov := definable_cov hT
  have hsn := definable_snoc (N := V)
  have hnb : Definable3 V (Nb T) := definable_nb hT
  let Good (u : ZFSet.{u}) : Prop := ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ Lim V F R O e T D u x
  have hG : Definable1 V Good := by unfold Good; zfdef [hcov, hsl]
  by_contra hno
  obtain ⟨φ, hφ, hbad⟩ := hC.exclude Good hG (fun u hu hgu K hK hKw hKo hKg ↦ by
    have huV := trans hF hu
    obtain ⟨x, hx, hcx, hlim⟩ := h.exists_cluster hcp hT hc
      (R := fun k x ↦ k ∈ K ∧ ∃ v ∈ FS.{u}, v = snoc u k ∧ Lim V F R O e T D v x)
      (by zfdef [hsn, hsl]) fun i hi ↦ by
        obtain ⟨k, hk, hik, hkK⟩ := hKo i hi
        obtain ⟨x, hx, hcx, hl⟩ := hKg k hkK
        exact ⟨k, hk, hik, x, hx, hcx, hkK, _, snoc_mem_finSeqs hu hk, rfl, hl⟩
    have hnl : ¬ Lim V F R O e T D u x := fun hl ↦ hgu ⟨x, hx, hcx, hl⟩
    unfold Lim at hnl
    push Not at hnl
    obtain ⟨n, hn, φ, hφ, p, hp, hpe, hnl⟩ := hnl
    have hxV := trans hW hx
    have hnV := trans hw hn
    refine ⟨ZFSet.sep (fun k ↦ ∃ b ∈ aleph1In V, (∃ v ∈ FS.{u}, v = snoc u k ∧
      Lim V F R O e T D v b) ∧ ∃ m ∈ ZFSet.omega.{u}, ∀ y ∈ aleph1In V, Nb T b m y → Nb T x n y) K,
        sep_mem_of_definable (by zfdef [hsn, hsl, hnb]) hK, ZFSet.sep_subset, fun i hi ↦ ?_,
          φ, hφ, fun k hk hle ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨k, hk, hik, b, hb, ⟨hkK, hl⟩, m, hm⟩ := hlim n i hi
      exact ⟨k, hk, hik, ZFSet.mem_sep.mpr ⟨hkK, b, hb, hl, _, zfNat_mem_omega m,
        fun y _ ↦ hm y⟩⟩
    · obtain ⟨hkK, b, hb, ⟨_, hv, rfl, hl⟩, m, hm, hbx⟩ := ZFSet.mem_sep.mp hk
      obtain ⟨r, hr, hre⟩ := hC.surj _ hv φ hφ
      have hrp := (hC.le_iff r hr p hp _ hv _ hu _ hφ _ hφ hre hpe).mpr hle
      obtain ⟨q, hq, hqr, y, hy, hby, hqy⟩ := hl m hm φ hφ r hr hre
      exact hnl q hq (htr q hq r hr p hp hqr hrp) y hy (hbx y hy hby) hqy) s hs hno
  obtain ⟨p, hp, hpe⟩ := hC.surj s hs φ hφ
  obtain ⟨r, hr, hrp, x, hx, hcx, hrx⟩ := hl p hp
  obtain ⟨t, ht, χ, hχ, hre⟩ := hC.total r hr
  refine hbad t ht χ hχ ((hC.le_iff r hr p hp t ht s hs χ hχ φ hφ hre hpe).mp hrp)
    ⟨x, hx, hcx, fun n hn ψ hψ p' hp' hpe' ↦ ?_⟩
  obtain ⟨ω, hω, hle⟩ := hC.upper χ hχ ψ hψ
  obtain ⟨q, hq, hqe⟩ := hC.surj t ht ω hω
  exact ⟨q, hq, (hC.le_iff q hq p' hp' t ht t ht ω hω ψ hψ hqe hpe').mpr (hle t ht).2, x, hx,
    h.2.1 x hx n hn, hdown r hr q hq x ((hC.le_iff q hq r hr t ht t ht ω hω χ hχ hqe hre).mpr
      (hle t ht).1) hrx⟩

/-- **Settling.** If below all conditions there are points outside any finite union of sets of the
system, then below all conditions all late points are limits. -/
private theorem exists_settled (hC : IsStemCopy V L F R O e) (hR : R ∈ V) (hO : O ∈ V)
    (htr : ∀ p ∈ O, ∀ q ∈ O, ∀ r ∈ O, ZFSet.pair p q ∈ R → ZFSet.pair q r ∈ R →
      ZFSet.pair p r ∈ R)
    (h : IsDenseSystemIn V T) (hf : HitsPoints V T) (hT : T ∈ V) (hD : Definable2 V D)
    (hdown : ∀ p ∈ O, ∀ q ∈ O, ∀ y, ZFSet.pair q p ∈ R → D p y → D q y)
    (hl : ∀ c ∈ codes V, ∀ r ∈ O, ∃ q ∈ O, ZFSet.pair q r ∈ R ∧ ∃ y ∈ aleph1In V,
      ¬ Cov V T c y ∧ D q y) :
    ∃ β ∈ aleph1In V, ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ O, ∃ q ∈ O,
      ZFSet.pair q r ∈ R ∧ ∃ y ∈ aleph1In V, Nb T a n y ∧ D q y := by
  have hcp := h.isCompactIn_of_hit le_rfl (isHitIn_one_iff_hitsPoints.mpr hf)
  have hFS : FS.{u} ∈ V := FS_mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hW := aleph1In_mem (M := V)
  have hsl := definable_lim hC.F_mem hR hO hC.e_mem hT hD
  have hnb : Definable3 V (Nb T) := definable_nb hT
  let S (s β : ZFSet.{u}) : Prop := ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u},
    ∃ x ∈ aleph1In V, Lim V F R O e T D s x ∧ Nb T a n x
  obtain ⟨β, hβ, hβs⟩ := exists_countable_bound hFS isCountableIn_finSeqs_omega (R := S)
    (by unfold S; zfdef [hsl, hnb]) fun s hs ↦ by
      have hsV := trans hFS hs
      obtain ⟨β, hβ, h'⟩ := hf (ZFSet.sep (Lim V F R O e T D s) (aleph1In V))
        (sep_mem_of_definable (by zfdef [hsl]) hW) ZFSet.sep_subset fun c hc ↦ by
          obtain ⟨x, hx, hcx, hx'⟩ := exists_lim hC hR hO htr h hcp hT hD hdown hc (hl c hc) hs
          exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, hx'⟩, hcx⟩
      refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
      obtain ⟨x, hx, hax⟩ := h' a ha hβa n hn
      exact ⟨x, (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2, hax⟩
  refine ⟨β, hβ, fun a ha hβa n hn r hr ↦ ?_⟩
  obtain ⟨s, hs, φ, hφ, hre⟩ := hC.total r hr
  obtain ⟨γ, hγ, hS⟩ := hβs s hs
  obtain ⟨x, -, hx, hax⟩ :=
    hS a ha ((isOrdinal_aleph1In.mem ha).isTransitive.mem_trans hγ hβa) n hn
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, hm⟩ := h.exists_nb_subset hax
  obtain ⟨q, hq, hqr, y, hy, hxy, hqy⟩ := hx _ (zfNat_mem_omega m) φ hφ r hr hre
  exact ⟨q, hq, hqr, y, hy, hm y hxy, hqy⟩

/-- **Preservation.** Generic extensions by posets with stems keep the dense systems which are hit
by single points. -/
theorem HitsPoints.of_isStemCopy {V' : Set ZFSet.{u}} [TransitiveModel V'] {H : Set ZFSet.{u}}
    (hX : IsGenExt V V' O R H) (hC : IsStemCopy V L F R O e) (hT : T ∈ V)
    (h : IsDenseSystemIn V T) (hf : HitsPoints V T) : HitsPoints V' T := by
  intro Y hY hYs hYl
  have h1 := hX.aleph1_eq
  have hW := aleph1In_mem (M := V)
  have hO := hX.P_mem
  have hR := hX.R_mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hcs : codes V' = codes V := codes_congr h1
  have hcov {c x : ZFSet.{u}} : Cov V' T c x ↔ Cov V T c x := by
    unfold Cov
    rw [h1]
  simp only [hcs, hcov] at hYl
  rw [h1] at hYs ⊢
  obtain ⟨E, hE, hEt⟩ := hX.exists_table hY
  have hcd := definable_cov hT
  have hnb : Definable3 V (Nb T) := definable_nb hT
  have hcm : codes V ∈ V := codes_mem
  -- a condition forces that the set is not covered by finitely many sets of the system
  let Late (p : ZFSet.{u}) : Prop := ∀ r ∈ O, ZFSet.pair r p ∈ R → ∀ c ∈ codes V, ∃ q ∈ O,
    ZFSet.pair q r ∈ R ∧ ∃ y ∈ aleph1In V, ¬ Cov V T c y ∧ ZFSet.pair q y ∈ E
  let Early (p : ZFSet.{u}) : Prop := ∃ c ∈ codes V, ∀ q ∈ O, ZFSet.pair q p ∈ R →
    ∀ y ∈ aleph1In V, ¬ Cov V T c y → ZFSet.pair q y ∉ E
  obtain ⟨p, hpH, hp⟩ : ∃ p ∈ H, Late p := by
    obtain ⟨p, hpH, hp | ⟨c, hc, hp⟩⟩ := hX.meets_dense (Φ := fun p ↦ Late p ∨ Early p)
      (by unfold Late Early; zfdef [hcd]) fun p hp ↦ by
        by_cases hL : Late p
        · exact ⟨p, hp, hX.le_refl p hp, .inl hL⟩
        · simp only [Late, not_forall] at hL
          obtain ⟨r, hr, hrp, c, hc, hn⟩ := hL
          push Not at hn
          exact ⟨r, hr, hrp, .inr ⟨c, hc, hn⟩⟩
    · exact ⟨p, hpH, hp⟩
    · obtain ⟨y, hy, hcy⟩ := hYl c hc
      obtain ⟨q, hq, hqy⟩ := (hEt.mem_iff y (hYs hy)).mp hy
      obtain ⟨r, hr, hrp, hrq⟩ := hX.directed p hpH q hq
      exact (hp r (hX.subset r hr) hrp y (hYs hy) hcy (hEt.mono q (hX.subset q hq) r
        (hX.subset r hr) y hrq hqy)).elim
  have hpO := hX.subset p hpH
  have hpV := trans hO hpO
  obtain ⟨β, hβ, hl⟩ := exists_settled hC hR hO hX.le_trans h hf hT
    (D := fun q y ↦ ZFSet.pair q y ∈ E ∨ ∀ r ∈ O, ZFSet.pair r q ∈ R → ZFSet.pair r p ∉ R)
    (by zfdef) (fun q hq r hr y hrq hq' ↦ hq'.imp (hEt.mono q hq r hr y hrq) fun h' t ht htr ↦
      h' t ht (hX.le_trans t ht r hr q hq htr hrq)) fun c hc r hr ↦ by
        by_cases hrp : ∃ s ∈ O, ZFSet.pair s r ∈ R ∧ ZFSet.pair s p ∈ R
        · obtain ⟨s, hs, hsr, hsp⟩ := hrp
          obtain ⟨q, hq, hqs, y, hy, hcy, hqy⟩ := hp s hs hsp c hc
          exact ⟨q, hq, hX.le_trans q hq s hs r hr hqs hsr, y, hy, hcy, .inl hqy⟩
        · push Not at hrp
          obtain ⟨y, hy, hcy⟩ := hYl c hc
          exact ⟨r, hr, hX.le_refl r hr, y, hYs hy, hcy, .inr hrp⟩
  refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  have haV := trans hW ha
  have hnV := trans hw hn
  obtain ⟨q, hq, hqp, y, hy, hay, hqy⟩ := hX.meets_below (Φ := fun q ↦ ∃ y ∈ aleph1In V,
    Nb T a n y ∧ ZFSet.pair q y ∈ E) (by zfdef [hnb]) hpH fun r hr hrp ↦ by
      obtain ⟨q, hq, hqr, y, hy, hay, hqy⟩ := hl a ha hβa n hn r hr
      exact ⟨q, hq, hqr, y, hy, hay, hqy.resolve_right fun h' ↦ h' q hq (hX.le_refl q hq)
        (hX.le_trans q hq r hr p hpO hqr hrp)⟩
  exact ⟨y, (hEt.mem_iff y hy).mpr ⟨q, hq, hqy⟩, hay⟩

end Step

end TopologyByExample.Forcing.SubOstaszewski
