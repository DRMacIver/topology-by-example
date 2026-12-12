/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Blocks

/-!
# Topological properties of the Ostaszewski construction

The ordinal blocks are compact by induction. The dichotomy between countable open
sets and open sets with complements covered by finitely many blocks then yields
normality, the Gδ condition for closed sets, and countable compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

private abbrev coveredBy (S F : Set ZFSet.{0}) : Prop :=
  ∀ x ∈ S, ∃ U ∈ F, x ∈ U

private def CompactPart (T : ZFSet.{0}) (S : Set ZFSet.{0}) : Prop :=
  ∀ F : Set ZFSet.{0}, F ⊆ T.toSet → coveredBy S F →
    ∃ G : Set ZFSet.{0}, G.Finite ∧ G ⊆ F ∧ coveredBy S G

private theorem finite_cover_blocks {K : ZFSet.{0}} {B F : Set ZFSet.{0}} (hb : B.Finite)
    (h : ∀ b ∈ B, ∃ G : Set ZFSet.{0}, G.Finite ∧ G ⊆ F ∧ coveredBy (apply K b).toSet G) :
    ∃ G : Set ZFSet.{0}, G.Finite ∧ G ⊆ F ∧
      coveredBy {x | ∃ b ∈ B, x ∈ apply K b} G := by
  induction B, hb using Set.Finite.induction_on with
  | empty =>
    exact ⟨∅, Set.finite_empty, Set.empty_subset _, fun _ ⟨b, hb, _⟩ ↦
      (Set.notMem_empty b hb).elim⟩
  | @insert b B _ _ ih =>
    obtain ⟨G, hgfin, hgf, hg⟩ := h b (Set.mem_insert _ _)
    obtain ⟨H, hhfin, hhf, hh⟩ := ih fun b hb ↦ h b (Set.mem_insert_of_mem _ hb)
    refine ⟨G ∪ H, hgfin.union hhfin, Set.union_subset hgf hhf, ?_⟩
    rintro x ⟨a, ha, hx⟩
    rcases Set.mem_insert_iff.mp ha with rfl | ha
    · obtain ⟨U, hu, hxu⟩ := hg x hx
      exact ⟨U, Or.inl hu, hxu⟩
    · obtain ⟨U, hu, hxu⟩ := hh x ⟨a, ha, hx⟩
      exact ⟨U, Or.inr hu, hxu⟩

private theorem compact_complement_of_blocks {K T X U : ZFSet.{0}}
    (hu : U ∈ T) (hcompact : ∀ b ∈ X, CompactPart T (apply K b).toSet)
    (hsub : ∀ b ∈ X, apply K b ⊆ X)
    {B : Set ZFSet.{0}} (hb : B.Finite) (hB : B ⊆ X.toSet)
    (hcov : ∀ x ∈ X, x ∉ U → ∃ b ∈ B, x ∈ apply K b) :
    CompactPart T (X \ U).toSet := by
  classical
  intro F hf hF
  have hUF : insert U F ⊆ T.toSet := by
    intro W hw
    rcases Set.mem_insert_iff.mp hw with rfl | hw
    · exact hu
    · exact hf hw
  obtain ⟨G, hG, hGF, hGC⟩ := finite_cover_blocks hb (fun b hb ↦
    hcompact b (hB hb) (insert U F) hUF (by
      intro x hx
      by_cases hxu : x ∈ U
      · exact ⟨U, Set.mem_insert _ _, hxu⟩
      · obtain ⟨V, hv, hxv⟩ := hF x (ZFSet.mem_sdiff.mpr ⟨hsub b (hB hb) hx, hxu⟩)
        exact ⟨V, Set.mem_insert_of_mem _ hv, hxv⟩))
  refine ⟨G ∩ F, hG.inter_of_left _, Set.inter_subset_right, ?_⟩
  intro x hx
  obtain ⟨hxX, hxu⟩ := ZFSet.mem_sdiff.mp hx
  obtain ⟨V, hv, hxv⟩ := hGC x (hcov x hxX hxu)
  rcases Set.mem_insert_iff.mp (hGF hv) with rfl | hvF
  · exact (hxu hxv).elim
  · exact ⟨V, ⟨hv, hvF⟩, hxv⟩

omit [TransitiveModel M] in
private theorem inter_open {X T U V : ZFSet.{0}} (htop : IsTopologyIn M X T)
    (hu : U ∈ T) (hv : V ∈ T) : U ∩ V ∈ T := by
  obtain ⟨W, hw, hW⟩ := htop.2.2.1 V hv U hu
  have heq : W = U ∩ V := ZFSet.ext fun x ↦
    ⟨fun hx ↦ ZFSet.mem_inter.mpr ((hW x (htop.2.1 W hw hx)).mp hx),
      fun hx ↦ (hW x (htop.2.1 U hu (ZFSet.mem_inter.mp hx).1)).mpr (ZFSet.mem_inter.mp hx)⟩
  exact heq ▸ hw

private theorem clopen_union {X T U V : ZFSet.{0}} (ht : T ∈ M)
    (htop : IsTopologyIn M X T) (hu : U ∈ T ∧ X \ U ∈ T)
    (hv : V ∈ T ∧ X \ V ∈ T) : U ∪ V ∈ T ∧ X \ (U ∪ V) ∈ T := by
  have hUV : U ∪ V = ZFSet.sUnion ({U, V} : ZFSet.{0}) := by
    ext x
    simp only [ZFSet.mem_union, ZFSet.mem_sUnion, ZFSet.mem_pair]
    constructor
    · rintro (h | h)
      · exact ⟨U, Or.inl rfl, h⟩
      · exact ⟨V, Or.inr rfl, h⟩
    · rintro ⟨W, rfl | rfl, h⟩
      · exact Or.inl h
      · exact Or.inr h
  have hc : X \ (U ∪ V) = (X \ U) ∩ (X \ V) := by
    ext x
    simp only [ZFSet.mem_sdiff, ZFSet.mem_union, ZFSet.mem_inter]
    tauto
  refine ⟨hUV ▸ union_open htop (upair_mem (trans ht hu.1) (trans ht hv.1)) ?_,
    hc ▸ inter_open htop hu.2 hv.2⟩
  intro W hw
  rcases ZFSet.mem_pair.mp hw with rfl | rfl
  · exact hu.1
  · exact hv.1

private theorem finite_clopen_union {X T : ZFSet.{0}} (ht : T ∈ M)
    (htop : IsTopologyIn M X T) {F : Set ZFSet.{0}} (hf : F.Finite)
    (hF : ∀ U ∈ F, U ∈ T ∧ X \ U ∈ T) :
    ∃ V ∈ T, (X \ V) ∈ T ∧ ∀ x, x ∈ V ↔ ∃ U ∈ F, x ∈ U := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    have he : (∅ : ZFSet.{0}) ∈ T := by
      rw [← ZFSet.sUnion_empty]
      exact union_open htop (empty_mem M) (ZFSet.empty_subset _)
    have hxc : X \ ∅ = X := by ext x; simp
    exact ⟨∅, he, hxc.symm ▸ htop.1, fun x ↦ by simp⟩
  | @insert U F _ _ ih =>
    obtain ⟨V, hv, hvc, hV⟩ := ih fun W hw ↦ hF W (Set.mem_insert_of_mem _ hw)
    have hnew := clopen_union ht htop (hF U (Set.mem_insert _ _)) ⟨hv, hvc⟩
    refine ⟨U ∪ V, hnew.1, hnew.2, fun x ↦ ?_⟩
    simp only [ZFSet.mem_union, hV, Set.mem_insert_iff]
    constructor
    · rintro (hx | ⟨W, hw, hx⟩)
      · exact ⟨U, Or.inl rfl, hx⟩
      · exact ⟨W, Or.inr hw, hx⟩
    · rintro ⟨W, rfl | hw, hx⟩
      · exact Or.inl hx
      · exact Or.inr ⟨W, hw, hx⟩

private theorem clopen_sdiff {X T U V : ZFSet.{0}} (ht : T ∈ M)
    (htop : IsTopologyIn M X T) (hu : U ∈ T ∧ X \ U ∈ T)
    (hv : V ∈ T ∧ X \ V ∈ T) : U \ V ∈ T ∧ X \ (U \ V) ∈ T := by
  have h₁ : U \ V = U ∩ (X \ V) := by
    ext x
    simp only [ZFSet.mem_sdiff, ZFSet.mem_inter]
    exact ⟨fun ⟨hx, hnv⟩ ↦ ⟨hx, htop.2.1 U hu.1 hx, hnv⟩,
      fun ⟨hx, _, hnv⟩ ↦ ⟨hx, hnv⟩⟩
  have h₂ : X \ (U \ V) = (X \ U) ∪ V := by
    ext x
    simp only [ZFSet.mem_sdiff, ZFSet.mem_union]
    have hV : x ∈ V → x ∈ X := fun h ↦ htop.2.1 V hv.1 h
    tauto
  have h₃ : X \ (X \ U) = U := by
    ext x
    simp only [ZFSet.mem_sdiff]
    have hU : x ∈ U → x ∈ X := fun h ↦ htop.2.1 U hu.1 h
    tauto
  exact ⟨h₁.symm ▸ inter_open htop hu.1 hv.2,
    h₂.symm ▸ (clopen_union ht htop ⟨hu.2, h₃.symm ▸ hu.1⟩ hv).1⟩

private theorem block_compact {X T K : ZFSet.{0}} (ht : T ∈ M) (ho : X.IsOrdinal)
    (hopen : ∀ U ∈ M, U ∈ T ↔ BasicOpen X K U)
    (hx : ∀ x ∈ X, x ∈ apply K x) (hsub : ∀ x ∈ X, apply K x ⊆ X)
    (hcl : ∀ x ∈ X, apply K x ∈ T ∧ X \ apply K x ∈ T) :
    ∀ x ∈ X, CompactPart T (apply K x).toSet := by
  classical
  intro x
  induction x using ZFSet.mem_wf.induction with
  | h x ih =>
    intro hxX F hFT hF
    obtain ⟨U, hu, hxU⟩ := hF x (hx x hxX)
    obtain ⟨B, hb, hB, hBasic⟩ :=
      ((hopen U (trans ht (hFT hu))).mp (hFT hu)).2 x hxU
    let V := X \ apply K x
    have hV : V ∈ T := (hcl x hxX).2
    have hIns : insert V F ⊆ T.toSet := by
      intro W hw
      rcases Set.mem_insert_iff.mp hw with rfl | hw
      · exact hV
      · exact hFT hw
    obtain ⟨G, hg, hGF, hG⟩ := finite_cover_blocks hb (fun b hb ↦ by
      have hbX := ho.isTransitive.mem_trans (hB hb) hxX
      refine ih b (hB hb) hbX (insert V F) hIns (fun z hz ↦ ?_)
      by_cases hzx : z ∈ apply K x
      · obtain ⟨W, hw, hzw⟩ := hF z hzx
        exact ⟨W, Set.mem_insert_of_mem _ hw, hzw⟩
      · exact ⟨V, Set.mem_insert _ _, ZFSet.mem_sdiff.mpr ⟨hsub b hbX hz, hzx⟩⟩)
    refine ⟨insert U (G ∩ F), (hg.inter_of_left _).insert _, ?_, ?_⟩
    · intro W hw
      rcases Set.mem_insert_iff.mp hw with rfl | hw
      · exact hu
      · exact hw.2
    · intro y hy
      by_cases hyU : y ∈ U
      · exact ⟨U, Set.mem_insert _ _, hyU⟩
      · have hex : ∃ b ∈ B, y ∈ apply K b := by
          by_contra hn
          exact hyU (hBasic y hy fun b hb hyb ↦ hn ⟨b, hb, hyb⟩)
        obtain ⟨W, hw, hyW⟩ := hG y hex
        rcases Set.mem_insert_iff.mp (hGF hw) with rfl | hwF
        · exact ((ZFSet.mem_sdiff.mp hyW).2 hy).elim
        · exact ⟨W, Set.mem_insert_of_mem _ ⟨hw, hwF⟩, hyW⟩

private theorem clopen_basis {X T K : ZFSet.{0}} (ht : T ∈ M)
    (htop : IsTopologyIn M X T) (ho : X.IsOrdinal)
    (hopen : ∀ U ∈ M, U ∈ T ↔ BasicOpen X K U)
    (hx : ∀ x ∈ X, x ∈ apply K x)
    (hsub : ∀ x ∈ X, apply K x ⊆ insert x x)
    (hcl : ∀ x ∈ X, apply K x ∈ T ∧ X \ apply K x ∈ T)
    {x U : ZFSet.{0}} (hu : U ∈ T) (hxu : x ∈ U) :
    ∃ V ∈ T, X \ V ∈ T ∧ x ∈ V ∧ V ⊆ U := by
  obtain ⟨B, hb, hB, hBasic⟩ := ((hopen U (trans ht hu)).mp hu).2 x hxu
  have hxX := htop.2.1 U hu hxu
  have hBx : ∀ b ∈ B, b ∈ X := fun b hb ↦ ho.isTransitive.mem_trans (hB hb) hxX
  obtain ⟨C, hc, hcc, heq⟩ := finite_clopen_union ht htop (hb.image (apply K))
    (fun W ⟨b, hb, heq⟩ ↦ heq ▸ hcl b (hBx b hb))
  have hxnc : x ∉ C := by
    intro h
    obtain ⟨W, ⟨b, hb, rfl⟩, hxW⟩ := (heq x).mp h
    rcases ZFSet.mem_insert_iff.mp (hsub b (hBx b hb) hxW) with h | h
    · exact ZFSet.mem_irrefl _ (h ▸ hB hb)
    · exact ZFSet.mem_asymm (hB hb) h
  have hdiff := clopen_sdiff ht htop (hcl x hxX) ⟨hc, hcc⟩
  refine ⟨apply K x \ C, hdiff.1, hdiff.2, ZFSet.mem_sdiff.mpr ⟨hx x hxX, hxnc⟩, ?_⟩
  intro y hy
  obtain ⟨hyK, hyC⟩ := ZFSet.mem_sdiff.mp hy
  exact hBasic y hyK fun b hb hyb ↦ hyC ((heq y).mpr ⟨apply K b, ⟨b, hb, rfl⟩, hyb⟩)

private theorem clopen_shrink {X T U V : ZFSet.{0}} (ht : T ∈ M)
    (htop : IsTopologyIn M X T)
    (hbasis : ∀ x ∈ V, ∃ W ∈ T, X \ W ∈ T ∧ x ∈ W ∧ W ⊆ V)
    (hc : CompactPart T (X \ U).toSet)
    (hUV : ∀ x ∈ X, x ∉ U → x ∈ V) :
    ∃ W ∈ T, X \ W ∈ T ∧ (X \ U) ⊆ W ∧ W ⊆ V := by
  let F := { W | W ∈ T ∧ X \ W ∈ T ∧ W ⊆ V }
  obtain ⟨G, hg, hGF, hG⟩ := hc F (fun _ h ↦ h.1) (by
    intro x hx
    obtain ⟨hxX, hxu⟩ := ZFSet.mem_sdiff.mp hx
    obtain ⟨W, hw, hwc, hxW, hWV⟩ := hbasis x (hUV x hxX hxu)
    exact ⟨W, ⟨hw, hwc, hWV⟩, hxW⟩)
  obtain ⟨W, hw, hwc, heq⟩ := finite_clopen_union ht htop hg
    (fun U hu ↦ ⟨(hGF hu).1, (hGF hu).2.1⟩)
  refine ⟨W, hw, hwc, fun x hx ↦ (heq x).mpr (hG x hx), ?_⟩
  intro x hx
  obtain ⟨A, ha, hxa⟩ := (heq x).mp hx
  exact (hGF ha).2.2 hxa

private theorem singleton_complement_open {X T K a : ZFSet.{0}}
    (hXm : X ∈ M) (ho : X.IsOrdinal) (ha : a ∈ X)
    (hopen : ∀ U ∈ M, U ∈ T ↔ BasicOpen X K U)
    (hx : ∀ x ∈ X, x ∈ apply K x)
    (hsub : ∀ x ∈ X, apply K x ⊆ insert x x)
    (hKX : ∀ x ∈ X, apply K x ⊆ X) : X \ {a} ∈ T := by
  apply (hopen _ (sdiff_mem hXm (singleton_mem (trans hXm ha)))).mpr
  refine ⟨fun _ h ↦ (ZFSet.mem_sdiff.mp h).1, ?_⟩
  intro x hxa
  obtain ⟨hxX, hne⟩ := ZFSet.mem_sdiff.mp hxa
  rcases (ho.mem hxX).mem_trichotomous (ho.mem ha) with h | rfl | h
  · refine ⟨∅, Set.finite_empty, Set.empty_subset _, fun y hy _ ↦
      ZFSet.mem_sdiff.mpr ⟨hKX x hxX hy, ?_⟩⟩
    intro hy'
    obtain rfl := ZFSet.mem_singleton.mp hy'
    rcases ZFSet.mem_insert_iff.mp (hsub x hxX hy) with rfl | hh
    · exact ZFSet.mem_irrefl _ h
    · exact ZFSet.mem_asymm h hh
  · exact (hne (ZFSet.mem_singleton.mpr rfl)).elim
  · refine ⟨{a}, Set.finite_singleton _, fun y hy ↦ (Set.mem_singleton_iff.mp hy).symm ▸ h,
      fun y hy hB ↦ ZFSet.mem_sdiff.mpr ⟨hKX x hxX hy, ?_⟩⟩
    intro hy'
    have hya := ZFSet.mem_singleton.mp hy'
    exact hB a (Set.mem_singleton _) (hya.symm ▸ hx a ha)

private theorem closed_gdelta_of_trace {X T U W : ZFSet.{0}}
    (hx : X ∈ M) (ht : T ∈ M) (hu : U ∈ T) (hw : W ∈ T)
    (hOne : ∀ x ∈ X, X \ {x} ∈ T)
    (huX : U ⊆ X) (hWU : X \ U ⊆ W)
    (hCount : IsCountableIn M (U ∩ W)) :
    ∃ F ∈ M, F ⊆ T ∧ IsCountableIn M F ∧
      ∀ p ∈ X, p ∉ U ↔ ∀ V ∈ F, p ∈ V := by
  classical
  let R (x V : ZFSet.{0}) := ∀ p ∈ X, p ∈ V ↔ p ≠ x
  have hDef : Definable2 M R :=
    (Delta0Pred.ball_const trans hx
      ((Delta0Pred.mem nonempty 0 2).iff (Delta0Pred.eq nonempty 0 1).not)).toDefinable
  obtain ⟨A, ha, hAT, hCnt, hselect, hall⟩ :=
    selectCountable (inter_mem (trans ht hu) (trans ht hw)) ht hCount hDef (by
      intro x hxA
      refine ⟨X \ {x}, hOne x (huX (ZFSet.mem_inter.mp hxA).1), ?_⟩
      intro p hp
      simp [ZFSet.mem_sdiff, hp])
  refine ⟨insert W A, insert_mem (trans ht hw) ha, ?_,
    isCountableIn_insert (trans ht hw) ha hCnt, ?_⟩
  · intro V hv
    rcases ZFSet.mem_insert_iff.mp hv with rfl | hv
    · exact hw
    · exact hAT hv
  · intro p hp
    constructor
    · intro hn V hv
      rcases ZFSet.mem_insert_iff.mp hv with rfl | hv
      · exact hWU (ZFSet.mem_sdiff.mpr ⟨hp, hn⟩)
      · obtain ⟨x, hxa, hRV⟩ := hall V hv
        exact (hRV p hp).mpr (fun hpx ↦ hn (hpx.symm ▸ (ZFSet.mem_inter.mp hxa).1))
    · intro h hpu
      have hpW := h W (ZFSet.mem_insert _ _)
      obtain ⟨V, hv, hRV⟩ := hselect p (ZFSet.mem_inter.mpr ⟨hpu, hpW⟩)
      exact (hRV p hp).mp (h V (ZFSet.mem_insert_iff.mpr (Or.inr hv))) rfl

private theorem countable_of_finite_blocks {K X W : ZFSet.{0}}
    (hW : W ∈ M) {B : Set ZFSet.{0}} (hb : B.Finite) (hBX : B ⊆ X.toSet)
    (hKM : ∀ b ∈ X, apply K b ∈ M) (hKC : ∀ b ∈ X, IsCountableIn M (apply K b))
    (hcov : ∀ x ∈ W, ∃ b ∈ B, x ∈ apply K b) : IsCountableIn M W := by
  obtain ⟨F, hFM, hFB, hFfin⟩ := realize_finite_aux (hb.image (apply K))
    (fun V ⟨b, hB, heq⟩ ↦ heq ▸ hKM b (hBX hB))
  have hCnt : IsCountableIn M (ZFSet.sUnion F) :=
    isCountableIn_sUnion_of_isCountableIn hFM (isCountableIn_of_isFiniteIn hFM hFfin)
      (fun V hVF ↦ by
        have hv : V ∈ F.toSet := hVF
        rw [hFB] at hv
        obtain ⟨b, hb, rfl⟩ := hv
        exact hKC b (hBX hb))
  apply isCountableIn_of_subset hW (sUnion_mem hFM) _ hCnt
  intro x hx
  obtain ⟨b, hB, hxb⟩ := hcov x hx
  refine ZFSet.mem_sUnion.mpr ⟨apply K b, ?_, hxb⟩
  change apply K b ∈ F.toSet
  rw [hFB]
  exact ⟨b, hB, rfl⟩

private theorem countable_cover_has_large_member {F : ZFSet.{0}} (hf : F ∈ M)
    (hCount : IsCountableIn M F) (hC : Covers (aleph1In M) F) :
    ∃ U ∈ F, ¬ IsCountableIn M U := by
  classical
  by_contra h
  push Not at h
  exact not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem
    (sUnion_mem hf) (fun x hx ↦ ZFSet.mem_sUnion.mpr (hC x hx))
    (isCountableIn_sUnion_of_isCountableIn hf hCount h))

private theorem internal_subcover {X T F : ZFSet.{0}} (ht : T ∈ M)
    (hF : F ⊆ T) {G : Set ZFSet.{0}} (hG : G.Finite) (hGF : G ⊆ F.toSet)
    (hCG : coveredBy X.toSet G) : FiniteSubcoverIn M X F := by
  obtain ⟨B, hb, heq, hfin⟩ := realize_finite_aux hG (fun U hu ↦ trans ht (hF (hGF hu)))
  refine ⟨B, hb, ?_, ?_, ?_⟩
  · intro U hu
    exact hGF (Set.ext_iff.mp heq U |>.mp hu)
  · intro x hx
    obtain ⟨U, hu, hxu⟩ := hCG x hx
    exact ⟨U, (Set.ext_iff.mp heq U).mpr hu, hxu⟩
  · obtain ⟨n, hj⟩ := hfin
    have hj' := hasBijectionIn_symm (trans omega_mem (zfNat_mem_omega n)) hb hj
    exact ⟨zfNat n, zfNat_mem_omega n, hj'.choose, hj'.choose_spec.1, hj'.choose_spec.2.1⟩

/-- The ordinal-block topology is internally perfectly normal, countably compact, and
noncompact when every open set is countable or its complement is finitely covered by
blocks. -/
theorem ostaszewski_properties {K T : ZFSet.{0}}
    (hk : K ∈ M) (hf : ZFSet.IsFunc (aleph1In M) (powersetIn M (aleph1In M)) K)
    (ht : T ∈ M) (htop : IsTopologyIn M (aleph1In M) T)
    (hx : ∀ x ∈ aleph1In M, x ∈ apply K x)
    (hsub : ∀ x ∈ aleph1In M, apply K x ⊆ insert x x)
    (hopen : ∀ U ∈ M, U ∈ T ↔ BasicOpen (aleph1In M) K U)
    (hcl : ∀ x ∈ aleph1In M, apply K x ∈ T ∧ (aleph1In M \ apply K x) ∈ T)
    (hdich : ∀ U ∈ T, IsCountableIn M U ∨ ∃ B : Set ZFSet.{0},
      B.Finite ∧ B ⊆ (aleph1In M).toSet ∧
        ∀ x ∈ aleph1In M, x ∉ U → ∃ b ∈ B, x ∈ apply K b) :
    BaseIn M (aleph1In M) T ∧ ¬ CompactIn M (aleph1In M) T false := by
  classical
  let X := aleph1In M
  have hXm : X ∈ M := aleph1In_mem
  have ho : X.IsOrdinal := isOrdinal_aleph1In
  have hKM : ∀ x ∈ X, apply K x ∈ M := fun x hx ↦ trans ht (hcl x hx).1
  have hKX : ∀ x ∈ X, apply K x ⊆ X := fun x hx ↦ htop.2.1 _ (hcl x hx).1
  have hKC : ∀ x ∈ X, IsCountableIn M (apply K x) := by
    intro x hxX
    have hxm := trans hXm hxX
    exact isCountableIn_of_subset (hKM x hxX) (insert_mem hxm hxm) (hsub x hxX)
      (isCountableIn_insert hxm hxm (isCountableIn_of_mem_aleph1In hxX))
  have hComp := block_compact ht ho hopen hx hKX hcl
  have hCompCompl {U : ZFSet.{0}} (hu : U ∈ T) (hn : ¬ IsCountableIn M U) :
      CompactPart T (X \ U).toSet := by
    rcases hdich U hu with h | ⟨B, hB, hBX, h⟩
    · exact (hn h).elim
    · exact compact_complement_of_blocks hu hComp hKX hB hBX h
  have hOne : ∀ x ∈ X, X \ {x} ∈ T :=
    fun x hxX ↦ singleton_complement_open hXm ho hxX hopen hx hsub hKX
  have hSeparate {U V : ZFSet.{0}} (hu : U ∈ T) (hv : V ∈ T)
      (hn : ¬ IsCountableIn M U) (hUV : ∀ x ∈ X, x ∈ V ∨ x ∈ U) :
      ∃ A ∈ T, ∃ B ∈ T, (∀ x ∈ X, x ∈ V ∨ x ∈ A) ∧
        (∀ x ∈ X, x ∈ U ∨ x ∈ B) ∧ ∀ x ∈ X, ¬ (x ∈ B ∧ x ∈ A) := by
    obtain ⟨W, hw, hwc, hUW, hWV⟩ := clopen_shrink ht htop
      (fun x h ↦ clopen_basis ht htop ho hopen hx hsub hcl hv h)
      (hCompCompl hu hn) (fun x hx h ↦ (hUV x hx).resolve_right h)
    refine ⟨X \ W, hwc, W, hw, ?_, ?_, ?_⟩
    · intro x hxX
      by_cases h : x ∈ W
      · exact Or.inl (hWV h)
      · exact Or.inr (ZFSet.mem_sdiff.mpr ⟨hxX, h⟩)
    · intro x hxX
      by_cases h : x ∈ U
      · exact Or.inl h
      · exact Or.inr (hUW (ZFSet.mem_sdiff.mpr ⟨hxX, h⟩))
    · exact fun x _ ⟨ha, hb⟩ ↦ (ZFSet.mem_sdiff.mp hb).2 ha
  constructor
  · refine ⟨htop, ?_, ?_, ?_⟩
    · intro U hu V hv hUV
      by_cases hU : IsCountableIn M U
      · have hnV : ¬ IsCountableIn M V := by
          intro hV
          exact not_isCountableIn_aleph1In (isCountableIn_of_subset hXm
            (union_mem (trans ht hv) (trans ht hu))
            (fun x hx ↦ ZFSet.mem_union.mpr (hUV x hx))
            (isCountableIn_union (trans ht hv) (trans ht hu) hV hU))
        obtain ⟨A, ha, B, hb, hAU, hBV, hAB⟩ :=
          hSeparate hv hu hnV (fun x hx ↦ (hUV x hx).symm)
        exact ⟨B, hb, A, ha, hBV, hAU, fun x hx h ↦ hAB x hx h.symm⟩
      · exact hSeparate hu hv hU hUV
    · intro U hu
      rcases hdich U hu with hc | ⟨B, hb, hBX, hcov⟩
      · exact closed_gdelta_of_trace hXm ht hu htop.1 hOne (htop.2.1 U hu)
          (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)
          (isCountableIn_of_subset (inter_mem (trans ht hu) hXm) (trans ht hu)
            (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hc)
      · obtain ⟨W, hw, _, heq⟩ := finite_clopen_union ht htop (hb.image (apply K))
          (fun V ⟨b, hb, hEq⟩ ↦ hEq ▸ hcl b (hBX hb))
        have hCount : IsCountableIn M W :=
          countable_of_finite_blocks (trans ht hw) hb hBX hKM hKC (by
            intro y hy
            obtain ⟨V, ⟨b, hb, rfl⟩, hyv⟩ := (heq y).mp hy
            exact ⟨b, hb, hyv⟩)
        exact closed_gdelta_of_trace hXm ht hu hw hOne (htop.2.1 U hu)
          (fun y hy ↦ by
            obtain ⟨b, hb, hyb⟩ := hcov y (ZFSet.mem_sdiff.mp hy).1 (ZFSet.mem_sdiff.mp hy).2
            exact (heq y).mpr ⟨apply K b, ⟨b, hb, rfl⟩, hyb⟩)
          (isCountableIn_of_subset (inter_mem (trans ht hu) (trans ht hw)) (trans ht hw)
            (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hCount)
    · intro F hF hFC
      simp only [ite_true]
      intro hCount
      obtain ⟨U, hu, hU⟩ := countable_cover_has_large_member hF hCount hFC.2
      obtain ⟨G, hG, hGF, hCov⟩ := hCompCompl (hFC.1 hu) hU F.toSet hFC.1
        (fun x hx ↦ hFC.2 x (ZFSet.mem_sdiff.mp hx).1)
      have hSub : insert U G ⊆ F.toSet := Set.insert_subset_iff.mpr ⟨hu, hGF⟩
      refine internal_subcover ht hFC.1 (hG.insert U) hSub (fun x hx ↦ ?_)
      by_cases hxu : x ∈ U
      · exact ⟨U, Set.mem_insert _ _, hxu⟩
      · obtain ⟨V, hv, hxv⟩ := hCov x (ZFSet.mem_sdiff.mpr ⟨hx, hxu⟩)
        exact ⟨V, Set.mem_insert_of_mem _ hv, hxv⟩
  · intro hCompact
    have hRan {U : ZFSet.{0}} (h : U ∈ ran K) : ∃ x ∈ X, U = apply K x := by
      obtain ⟨x, hxu⟩ := mem_ran.mp h
      exact ⟨x, (ZFSet.pair_mem_prod.mp (hf.1 hxu)).1,
        (apply_eq_of_mem (isFunction_of_isFunc hf) hxu).symm⟩
    have hR : ran K ⊆ T := by
      intro U hu
      obtain ⟨x, hx, rfl⟩ := hRan hu
      exact (hcl x hx).1
    have hCov : Covers X (ran K) := fun x hxX ↦ ⟨apply K x,
      mem_ran.mpr ⟨x, pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hxX)⟩,
      hx x hxX⟩
    obtain ⟨G, hG, hGR, hGC, n, hn, hinj⟩ := hCompact (ran K) (ran_mem hk) ⟨hR, hCov⟩
    have hnm : n ∈ M := trans omega_mem hn
    have hCnt : IsCountableIn M G :=
      isCountableIn_of_hasInjectionIn hG hnm hinj
        (isCountableIn_of_subset hnm omega_mem (isOrdinal_omega.isTransitive _ hn)
          isCountableIn_omega)
    obtain ⟨U, hu, hU⟩ := countable_cover_has_large_member hG hCnt hGC
    obtain ⟨x, hx, rfl⟩ := hRan (hGR hu)
    exact hU (hKC x hx)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
