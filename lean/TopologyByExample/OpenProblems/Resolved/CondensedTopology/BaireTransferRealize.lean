/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferSetting
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.UniversalLimit
import TopologyByExample.Forcing.HechlerSplitting.Matched
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Prescribing true conditions of a layered order

We compare a layered order over an intermediate model `W` with the rest of an iteration of Hechler
forcing. If the true conditions of a stage are generic, then so are those of the next stage. If a
true condition `c` of a stage is a reduction of a condition `d` of a later stage, then the generic
filter can be changed at finitely many later stages so that `d` becomes true. The change retains
a given condition of the iteration that does not use the later stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel TreePoset Book

variable {M : CTM.{u}} {B : Book M} {C α γ e δ i j l n k k₀ : ZFSet.{u}} {W F G N : Set ZFSet.{u}}
  [TransitiveModel W] {Q : ForcingPoset W} {L : ZFSet.{u} → ForcingPoset W}

namespace Setting

variable (h : Setting B C α γ e W F Q δ L N n k₀)
include h

/-- The coordinate at a matching stage is generic for a coded copy of Hechler forcing, and the copy
depends only on the earlier part of the filter. -/
theorem coded_at (hj : j ∈ δ) {K U : Set ZFSet.{u}} [TransitiveModel U]
    (hK : IsGeneric (B.poset (h.index hj)) K) (hU : B.ext (apply e j) K = U) :
    ∃ R, ∃ e' ∈ U, IsCodedCopy U (aleph1In M.carrier) C R e' ∧
      ∀ G, IsGeneric (B.poset h.last) G → B.res G (apply e j) = K →
        IsGenericSet U (aleph1In M.carrier) R (B.coord G (apply e j)) := by
  obtain ⟨e', he', hc⟩ := h.coded.copy' (h.index_lt hj) hK hU
  refine ⟨_, e', he', hc, fun G hG hr ↦ ?_⟩
  subst hr hU
  exact coord_generic h.last hG (h.maps j hj).1 (h.coded.good _ (h.index_lt hj))

/-- The true conditions of a stage belong to the model at the matching stage. -/
theorem true_mem (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F) (hj : j ∈ δ)
    (hk : TrueSet n k₀ (stemsOf B C e α G) j k) :
    k ∈ B.ext (apply e j) (B.res G (apply e j)) := by
  obtain ⟨k', hk', h'⟩ := h.exists_true hG hF hj
  exact hk.unique h.layers h.ordinal h.begin h' (ZFSet.mem_insert_of_mem _ hj)
    (fun _ _ _ _ ↦ Iff.rfl) ▸ hk'

/-- The successor stage of the comparison. -/
theorem generic_succ (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F) (hj : j ∈ δ)
    (hjN : j ∈ N) (hk : TrueSet n k₀ (stemsOf B C e α G) (insert j j) k)
    (ih : ∀ k, TrueSet n k₀ (stemsOf B C e α G) j k → GenericIn (L j) N k) :
    GenericIn (L (insert j j)) N k := by
  have hi := h.index hj
  have hK := res_generic h.last hi (h.subset hj) hG
  have := ext_model hi hK
  have hs := succ_stage_mem h.ordinal hj
  have hjs := ZFSet.mem_insert j j
  have hkj := hk.restrict h.layers h.ordinal h.begin hs hjs
  have hW := h.model_subset hi (h.maps j hj).2 hK ((res_res hi h.start (h.maps j hj).2).trans hF)
  have hO := subset_ext hi hK (aleph1In_mem (M := M.carrier))
  obtain ⟨R, e', he', hc, hg⟩ := h.coded_at hj hK rfl
  have hg := hg G hG rfl
  refine GenericIn.succ h.layers h.length h.ordinal h.adequate hj hjN (ih _ hkj) hW
    (h.true_mem hG hF hj hkj) ⟨n, hW h.n_mem, fun x hx ↦ ?_⟩ (isHechlerReal_codedReal hc hg hO he')
    (hk.next h.layers h.ordinal h.begin hj fun s hsF ↦ ?_)
  · rw [h.begin.mem_iff]
    refine and_iff_right (h.layers.mono_subset h.ordinal (ZFSet.mem_insert _ _) hs ?_ hx)
    exact fun a ha ↦ (ZFSet.mem_insert_iff.mp ha).elim (fun h ↦ h ▸ hj) fun ha ↦
      h.ordinal.isTransitive _ hj ha
  exact (stemsOf_iff h.last hG).trans (mem_codedStems_iff hc hg hO he' hsF)

/-- A reduction of a condition of the same stage puts it into the filter. -/
theorem mem_of_reduces (hj : j ∈ insert δ δ) (hjN : j ∈ N) (hk : GenericIn (L j) N k)
    (hl : l ∈ insert δ δ) (hjl : l = j ∨ j ∈ l) {c d : ZFSet.{u}} (hc : c ∈ k) (hd : d ∈ (L j).P)
    (hdN : d ∈ N) (hr : Reduces L j l c d) : d ∈ k := by
  obtain ⟨D, hDN, hD⟩ := h.adequate.cone j hj hjN d hd hdN
  obtain ⟨x, hx, hxD⟩ := hk.meets D hDN ⟨fun q hq ↦ ((hD q).mp hq).1, fun p hp ↦ by
    by_cases hc : ∃ r ∈ (L j).P, (L j).Le r p ∧ (L j).Le r d
    · obtain ⟨r, hr, hrp, hrd⟩ := hc
      exact ⟨r, (hD r).mpr ⟨hr, .inl hrd⟩, hrp⟩
    push Not at hc
    exact ⟨p, (hD p).mpr ⟨hp, .inr hc⟩, (L j).le_refl p hp⟩⟩
  obtain ⟨hxP, hxd | hxd⟩ := (hD x).mp hxD
  · exact hk.upward x hx d hdN hxd
  obtain ⟨r, hr', hrx, hrc⟩ := hk.dir x hx c hc
  have hrP := (hk.sub r hr').1
  obtain ⟨y, hy, hyr, hyd⟩ := hr r hrP hrc
  obtain ⟨z, hz, -, hzw⟩ := h.layers.exists_reduction h.ordinal hj l hl hjl y hy
  exact (hxd z hz ((hzw r hrP hyr).trans hrx) (hzw d hd hyd)).elim

/-- A name has values below some function of the model at the matching stage. -/
private theorem exists_bound (hj : j ∈ δ) (hjN : j ∈ N) (hk : GenericIn (L j) N k) {τ : ZFSet.{u}}
    (hτ : τ ∈ N) (hn : TotalName (L j) τ) {U : Set ZFSet.{u}} [TransitiveModel U] (hτU : τ ∈ U)
    (hkU : k ∈ U) : ∃ φ ∈ funsIn U natSeqs.{u} ZFSet.omega,
      ∀ v ∈ natSeqs.{u}, ∃ m ∈ ZFSet.omega.{u},
      m ⊆ apply φ v ∧ ∃ t ∈ k, ZFSet.pair (ZFSet.pair v m) t ∈ τ := by
  have hF : natSeqs.{u} ∈ U := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ U := omega_mem
  obtain ⟨φ, hφ, hφf, hφv⟩ := exists_selector_of_definable hF hw (M := U)
    (P := fun v n ↦ ∃ m ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ t ∈ k,
      ZFSet.pair (ZFSet.pair v m) t ∈ τ) (by zfdef) fun v hv ↦ by
        obtain ⟨m, hm, t, ht, hp⟩ := hk.exists_value h.adequate hj hjN hτ hn hv
        exact ⟨m, hm, m, hm, fun _ h ↦ h, t, ht, hp⟩
  exact ⟨φ, (mem_funsIn hF hw).mpr ⟨hφ, hφf⟩, hφv⟩

/-- The true conditions of a stage do not change with the later part of the filter. -/
private theorem true_transfer {G' : Set ZFSet.{u}} (hG : IsGeneric (B.poset h.last) G)
    (hG' : IsGeneric (B.poset h.last) G') (hj : j ∈ δ)
    (hr : B.res G' (apply e j) = B.res G (apply e j))
    (hk : TrueSet n k₀ (stemsOf B C e α G) j k) : TrueSet n k₀ (stemsOf B C e α G') j k :=
  hk.congr fun l hl s _ ↦ by rw [← h.stems_res hG hj hl, ← h.stems_res hG' hj hl, hr]

/-- A condition with the last stage `j` whose earlier part is true becomes true after a change
of the generic filter at the matching stage. -/
private theorem realize_top (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F) (hj : j ∈ δ)
    (hjN : j ∈ N) (hk : TrueSet n k₀ (stemsOf B C e α G) j k) (hkg : GenericIn (L j) N k)
    (hl : l ∈ insert δ δ) {c s τ q : ZFSet.{u}} (hq : q ∈ G) (hfree : apply e j ∉ dom q)
    (hc : c ∈ k) (hd : top c j s τ ∈ (L l).P) (hdN : top c j s τ ∈ N) :
    ∃ G', IsGeneric (B.poset h.last) G' ∧ q ∈ G' ∧ B.res G' (apply e j) = B.res G (apply e j) ∧
      ∃ k', TrueSet n k₀ (stemsOf B C e α G') l k' ∧ top c j s τ ∈ k' := by
  have hi := h.index hj
  have hγ := (h.maps j hj).2
  have hK := res_generic h.last hi (h.subset hj) hG
  have := ext_model hi hK
  have hFF := natSeqs_mem (V := B.ext (apply e j) (B.res G (apply e j)))
  obtain ⟨hjl, hcP, hsF, hτ, hn⟩ := h.layers.of_top_mem hl hd
  have hW := h.model_subset hi hγ hK ((res_res hi h.start hγ).trans hF)
  have hO := subset_ext hi hK (aleph1In_mem (M := M.carrier))
  have hτN := (h.adequate.lookup.unpair (h.adequate.lookup.unpair
    (h.adequate.lookup.unpair hdN).2).2).2
  obtain ⟨φ, hφ, hφv⟩ := h.exists_bound hj hjN hkg hτN hn (hW hτ) (h.true_mem hG hF hj hk)
  obtain ⟨R, e', he', hco, hg⟩ := h.coded_at hj hK rfl
  obtain ⟨η, hη, hηe⟩ := hco.surj s hsF φ hφ
  obtain ⟨G', hG', hqG, hr, hηG⟩ := exists_coord_through h.last hG hq (h.maps j hj).1 hfree hη
  have hF' : B.res G' γ = F := by
    rw [← res_res hi h.start hγ, hr, res_res hi h.start hγ, hF]
  obtain ⟨k', -, hk'⟩ := h.exists_true_top hG' hF' hl
  have hkk := h.true_transfer hG hG' hj hr hk
  have hjl' := (ZFSet.isOrdinal_succ h.ordinal).mem hl |>.isTransitive _ hjl
  have hag (x) (hx : x ∈ (L j).P) : x ∈ k ↔ x ∈ k' :=
    hkk.agree h.layers h.ordinal h.begin hk' j (ZFSet.mem_insert_of_mem _ hj) (fun _ h ↦ h) hjl'
      (fun _ _ _ _ ↦ Iff.rfl) x hx
  have hg' := hg G' hG' hr
  obtain ⟨h1, h2⟩ := codedReal_bound hco hg' hO he' hηG hsF hφ hηe
  have hst {s : ZFSet.{u}} (hs : s ∈ natSeqs) :
      stemsOf B C e α G' j s ↔ s ⊆ codedReal C (B.coord G' (apply e j)) :=
    (stemsOf_iff h.last hG').trans (mem_codedStems_iff hco hg' hO he' hs)
  refine ⟨G', hG', hqG, hr, k', hk', (hk'.top_iff h.layers h.ordinal h.begin).mpr
    ⟨(h.begin.mem_iff _).mpr ⟨?_, hdN⟩, hjl, (hag c hcP).mp hc, (hst hsF).mpr h1,
      fun v hv a ha hsv hva ↦ ?_⟩⟩
  · exact h.layers.top_mem (ZFSet.mem_insert _ _) hj hcP hsF hτ hn
  obtain ⟨m, hm, hmφ, t, ht, hp⟩ := hφv v hv
  exact ⟨m, hm, hmφ.trans (h2 v hv a ha hsv ((hst (snoc_mem_finSeqs hv ha)).mp hva)), t,
    (hag t (hkg.sub t ht).1).mp ht, hp⟩

/-- **Realisation.** Let `c` be a true condition of the stage `j` that is a reduction of `d`. Then
`d` becomes true after a change of the generic filter at finitely many stages after `j`. -/
theorem realize (hi : i ∈ insert δ δ) (hj : j ∈ i) (hjN : j ∈ N) {q : ZFSet.{u}}
    (hfree : ∀ l ∈ i, l ∈ N → l ∉ j → apply e l ∉ dom q)
    (hgen : ∀ l ∈ i, l ∈ N → ∀ G, IsGeneric (B.poset h.last) G → B.res G γ = F → ∀ k,
      TrueSet n k₀ (stemsOf B C e α G) l k → GenericIn (L l) N k)
    (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F) (hq : q ∈ G)
    (hk : TrueSet n k₀ (stemsOf B C e α G) j k) {c : ZFSet.{u}} (hc : c ∈ k) (l : ZFSet.{u})
    (hl' : l ∈ insert δ δ) (hl : l ⊆ i) (hjl : l = j ∨ j ∈ l) (d : ZFSet.{u})
    (hd : d ∈ (L l).P) (hdN : d ∈ N) (hr : Reduces L j l c d) :
    ∃ G', IsGeneric (B.poset h.last) G' ∧ q ∈ G' ∧ B.res G' (apply e j) = B.res G (apply e j) ∧
      ∃ k', TrueSet n k₀ (stemsOf B C e α G') l k' ∧ d ∈ k' := by
  have hoD := ZFSet.isOrdinal_succ h.ordinal
  have hj' := stage_mem h.ordinal hi hj
  have hδ {l} (hl : l ∈ i) : l ∈ δ := by
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact hl
    exact h.ordinal.isTransitive _ hi hl
  induction l using ZFSet.inductionOn generalizing d with
  | h l ih =>
  by_cases hdj : d ∈ (L j).P
  · have hdk := h.mem_of_reduces hj' hjN (hgen j hj hjN G hG hF k hk) hl' hjl hc hdj hdN hr
    obtain ⟨k', -, hk'⟩ := h.exists_true_top hG hF hl'
    refine ⟨G, hG, hq, rfl, k', hk', (hk.agree h.layers h.ordinal h.begin hk' j hj'
      (fun _ h ↦ h) ?_ (fun _ _ _ _ ↦ Iff.rfl) d hdj).mp hdk⟩
    rcases hjl with rfl | hjl
    · exact fun _ h ↦ h
    exact (hoD.mem hl').isTransitive _ hjl
  rcases (h.layers.mem_iff l hl' d).mp hd with ⟨q', hq', rfl⟩ |
    ⟨l₁, hl₁, c₁, hc₁, s, hsF, τ, hτ, hn, rfl⟩
  · exact (hdj (h.layers.base_mem hj' hq')).elim
  have hlj : l₁ ∉ j := fun hlj ↦ hdj (h.layers.top_mem hj' hlj hc₁ hsF hτ hn)
  have hl₁' := stage_mem h.ordinal hl' hl₁
  have hl₁i := hl hl₁
  have hjl₁ : l₁ = j ∨ j ∈ l₁ := by
    rcases (hoD.mem hl₁').mem_trichotomous (hoD.mem hj') with h | h | h
    exacts [(hlj h).elim, .inl h, .inr h]
  obtain ⟨hc₁N, h2⟩ := h.adequate.lookup.unpair hdN
  have hl₁N := (h.adequate.lookup.unpair h2).1
  obtain ⟨G₁, hG₁, hqG₁, hr₁, k₁, hk₁, hck⟩ := ih l₁ hl₁ hl₁'
    ((hoD.mem hi).isTransitive _ hl₁i) hjl₁ c₁ hc₁ hc₁N fun c' hc' hle ↦ by
    obtain ⟨x, hx, hxc, hxd⟩ := hr c' hc' hle
    obtain ⟨z, hz, -, hzw⟩ := h.layers.exists_reduction h.ordinal hl₁' l hl' (.inr hl₁) x hx
    refine ⟨z, hz, hzw c' ?_ hxc, hzw c₁ hc₁ (hxd.trans (h.layers.top_le hl' hd))⟩
    rcases hjl₁ with rfl | hjl₁
    · exact hc'
    exact h.layers.mono h.ordinal hl₁' hjl₁ hc'
  have hγ := (h.maps j (hδ hj)).2
  have hij := h.index (hδ hj)
  have hF₁ : B.res G₁ γ = F := by
    rw [← res_res hij h.start hγ, hr₁, res_res hij h.start hγ, hF]
  obtain ⟨G₂, hG₂, hqG₂, hr₂, k₂, hk₂, hdk⟩ := h.realize_top hG₁ hF₁ (hδ hl₁i) hl₁N hk₁
    (hgen l₁ hl₁i hl₁N G₁ hG₁ hF₁ k₁ hk₁) hl' hqG₁ (hfree l₁ hl₁i hl₁N hlj) hck hd hdN
  refine ⟨G₂, hG₂, hqG₂, ?_, k₂, hk₂, hdk⟩
  have hsub : apply e j ⊆ apply e l₁ := by
    rcases hjl₁ with rfl | hjl₁
    · exact fun _ h ↦ h
    exact B.subset_of_mem (h.index (hδ hl₁i)) (h.mono l₁ (hδ hl₁i) j hjl₁)
  rw [← res_res (h.index (hδ hl₁i)) hij hsub, hr₂, res_res (h.index (hδ hl₁i)) hij hsub, hr₁]

assert_standard_axioms realize

end Setting

end TopologyByExample.Forcing.Hechler
