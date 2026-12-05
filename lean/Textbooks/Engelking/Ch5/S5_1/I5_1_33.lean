import Engelking.Glossary.Ch5
import Engelking.Ch1.S1_5.I1_5_20
import Engelking.Ch5.S5_1.I5_1_5
import Engelking.Ch5.S5_1.I5_1_6
import Engelking.Ch5.S5_1.I5_1_11
open Set Topology
namespace Engelking

universe u

/-- A normal space (in the book's sense) is regular. -/
private lemma isRegularSpace_of_isNormalSpace_private {Z : Type u} [TopologicalSpace Z]
    (h : IsNormalSpace Z) : IsRegularSpace Z := by
  have hT1 : T1Space Z := h.1
  refine ⟨hT1, fun x F hF hx => ?_⟩
  obtain ⟨U, V, hU, hV, hxU, hFV, hUV⟩ :=
    h.2 {x} F isClosed_singleton hF (Set.singleton_inter_eq_empty.2 hx)
  exact ⟨U, V, hU, hV, Set.singleton_subset_iff.1 hxU, hFV, hUV⟩

/-- The core construction: for a closed locally finite (in the sense of the book) family
`G` of closed sets with `G s ⊆ f⁻¹ A_s`, the sets `W G s = f⁻¹ A_s \ f⁻¹ f(⋃_{t<s} G t)` are open
and cover `X`. Iterating (Lemma 5.1.6) gives the families `F n` of the book, and the sets
`V n s` below form the σ-discrete open refinement of the book. -/
private lemma sigma_discrete_refinement_private {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsParacompact X) (f : X → Y) (hf : IsClosedMapping f)
    (hsurj : Function.Surjective f) (S : Type u) (A : S → Set Y) (hA : IsOpenCover A) :
    ∃ (T : Type u) (B : T → Set Y), IsOpenCover B ∧ IsRefinement B A ∧
      IsSigmaLocallyFiniteFamily B := by
  classical
  have hXn : IsNormalSpace X := isNormalSpace_of_isParacompact hX
  have hXreg : IsRegularSpace X := isRegularSpace_of_isNormalSpace_private hXn
  have hfc : Continuous f := hf.1
  have hfcl : ∀ C : Set X, IsClosed C → IsClosed (f '' C) := fun C hC => hf.2 C hC
  have href : ∀ (S' : Type u) (A' : S' → Set X), IsOpenCover A' →
      ∃ (T : Type u) (B : T → Set X), IsCover B ∧ LocallyFiniteFamily B ∧ IsRefinement B A' := by
    intro S' A' hA'
    obtain ⟨T, B, hB, hR, hlf⟩ := hX.2 S' A' hA'
    exact ⟨T, B, hB.1, hlf, hR⟩
  -- a well-ordering `r` of `S`
  obtain ⟨r, hr, htrans⟩ : ∃ r : S → S → Prop, IsWellOrder S r ∧ IsTrans S r :=
    ⟨WellOrderingRel, inferInstance, inferInstance⟩
  have hwf : WellFounded r := IsWellOrder.wf
  have htr : ∀ a b c : S, r a b → r b c → r a c := fun a b c h1 h2 => IsTrans.trans a b c h1 h2
  -- unions of locally finite families of closed sets are closed
  have hUc : ∀ (G : S → Set X) (P : S → Prop), LocallyFiniteFamily G →
      (∀ s, IsClosed (G s)) → IsClosed (⋃ t, ⋃ (_ : P t), G t) := by
    intro G P hG hGc
    have h1 : LocallyFinite (fun t : {t // P t} => G t.1) :=
      (locallyFiniteFamily_iff.1 hG).comp_injective Subtype.val_injective
    have h2 := h1.isClosed_iUnion (fun t => hGc t.1)
    convert h2 using 1
    ext x
    simp
  obtain ⟨W, hW⟩ : ∃ W : (S → Set X) → S → Set X, ∀ G s,
      W G s = f ⁻¹' A s ∩ (f ⁻¹' (f '' ⋃ t, ⋃ (_ : r t s), G t))ᶜ :=
    ⟨fun G s => f ⁻¹' A s ∩ (f ⁻¹' (f '' ⋃ t, ⋃ (_ : r t s), G t))ᶜ, fun _ _ => rfl⟩
  have hWsub : ∀ G s, W G s ⊆ f ⁻¹' A s := by
    intro G s
    rw [hW]
    exact Set.inter_subset_left
  have hWopen : ∀ G : S → Set X, (∀ s, IsClosed (G s)) → LocallyFiniteFamily G →
      ∀ s, IsOpen (W G s) := by
    intro G hGc hG s
    rw [hW]
    refine IsOpen.inter ((hA.2 s).preimage hfc) ?_
    exact ((hfcl _ (hUc G (fun t => r t s) hG hGc)).preimage hfc).isOpen_compl
  have hWcov : ∀ G : S → Set X, (∀ s, G s ⊆ f ⁻¹' A s) → IsCover (W G) := by
    intro G hGA
    rw [isCover_iff_forall_exists]
    intro x
    obtain ⟨s1, hs1⟩ := isCover_iff_forall_exists.1 hA.1 (f x)
    obtain ⟨s0, hs0, hmin⟩ := hwf.has_min {s | f x ∈ A s} ⟨s1, hs1⟩
    refine ⟨s0, ?_⟩
    rw [hW]
    refine ⟨hs0, fun hx => ?_⟩
    have hx' : f x ∈ f '' ⋃ t, ⋃ (_ : r t s0), G t := hx
    obtain ⟨z, hz, hzx⟩ := hx'
    obtain ⟨t, hzt⟩ := mem_iUnion.1 hz
    obtain ⟨htr', hzG⟩ := mem_iUnion.1 hzt
    have hfA : f x ∈ A t := by
      rw [← hzx]
      exact hGA t hzG
    exact hmin t hfA htr'
  have hstep : ∀ G : S → Set X, (∀ s, IsClosed (G s)) → LocallyFiniteFamily G →
      (∀ s, G s ⊆ f ⁻¹' A s) →
      ∃ G' : S → Set X, IsClosedCover G' ∧ LocallyFiniteFamily G' ∧ ∀ s, G' s ⊆ W G s := by
    intro G hGc hG hGA
    obtain ⟨G', hG'c, hG'lf, hG'sub⟩ :=
      exists_closed_locallyFinite_cover_shrinking hXreg href S (W G)
        ⟨hWcov G hGA, hWopen G hGc hG⟩
    exact ⟨G', hG'c, hG'lf, hG'sub⟩
  choose! next hnext using hstep
  have hnext' : ∀ G : S → Set X, (∀ s, IsClosed (G s)) → LocallyFiniteFamily G →
      (∀ s, G s ⊆ f ⁻¹' A s) →
      (∀ s, IsClosed (next G s)) ∧ LocallyFiniteFamily (next G) ∧
        (∀ s, next G s ⊆ f ⁻¹' A s) ∧ IsCover (next G) ∧ ∀ s, next G s ⊆ W G s := by
    intro G hGc hG hGA
    obtain ⟨⟨hcov, hcl⟩, hlf, hsub⟩ := hnext G hGc hG hGA
    exact ⟨hcl, hlf, fun s => (hsub s).trans (hWsub G s), hcov, hsub⟩
  -- the recursive construction of the covers `F n` of the book
  obtain ⟨F, hF0, hFs⟩ : ∃ F : ℕ → S → Set X,
      F 0 = next (fun _ => ∅) ∧ ∀ n, F (n + 1) = next (F n) :=
    ⟨fun n => Nat.rec (motive := fun _ => S → Set X) (next (fun _ => ∅))
      (fun _ G => next G) n, rfl, fun n => rfl⟩
  have hempty_lf : LocallyFiniteFamily (fun _ : S => (∅ : Set X)) := by
    rw [locallyFiniteFamily_iff]
    intro x
    exact ⟨univ, Filter.univ_mem, by simp⟩
  have hFinv : ∀ n, (∀ s, IsClosed (F n s)) ∧ LocallyFiniteFamily (F n) ∧
      (∀ s, F n s ⊆ f ⁻¹' A s) ∧ IsCover (F n) := by
    intro n
    induction n with
    | zero =>
      rw [hF0]
      obtain ⟨h1, h2, h3, h4, _⟩ := hnext' (fun _ => ∅) (fun _ => isClosed_empty) hempty_lf
        (fun _ => Set.empty_subset _)
      exact ⟨h1, h2, h3, h4⟩
    | succ n ih =>
      rw [hFs n]
      obtain ⟨h1, h2, h3, h4, _⟩ := hnext' (F n) ih.1 ih.2.1 ih.2.2.1
      exact ⟨h1, h2, h3, h4⟩
  have hcovF : ∀ n, IsCover (F n) := fun n => (hFinv n).2.2.2
  have hF12 : ∀ n s, F (n + 1) s ⊆ W (F n) s := by
    intro n s
    rw [hFs n]
    exact (hnext' (F n) (hFinv n).1 (hFinv n).2.1 (hFinv n).2.2.1).2.2.2.2 s
  have hImgCl : ∀ (m : ℕ) (P : S → Prop), IsClosed (f '' ⋃ t, ⋃ (_ : P t), F m t) :=
    fun m P => hfcl _ (hUc (F m) P (hFinv m).2.1 (hFinv m).1)
  -- the open sets `V n s` of the book
  obtain ⟨V, hV⟩ : ∃ V : ℕ → S → Set Y, ∀ n s, V n s =
      (f '' (⋃ t, ⋃ (_ : t ≠ s), F n t) ∪ f '' (⋃ t, ⋃ (_ : r t s), F (n + 1) t))ᶜ :=
    ⟨fun n s => (f '' (⋃ t, ⋃ (_ : t ≠ s), F n t) ∪ f '' (⋃ t, ⋃ (_ : r t s), F (n + 1) t))ᶜ,
      fun _ _ => rfl⟩
  have hVopen : ∀ n s, IsOpen (V n s) := by
    intro n s
    rw [hV]
    exact ((hImgCl n (fun t => t ≠ s)).union (hImgCl (n + 1) (fun t => r t s))).isOpen_compl
  have hV1 : ∀ n s y, y ∈ V n s → ∃ x ∈ F n s, f x = y := by
    intro n s y hy
    rw [hV, Set.mem_compl_iff] at hy
    obtain ⟨x, rfl⟩ := hsurj y
    obtain ⟨t, hxt⟩ := isCover_iff_forall_exists.1 (hcovF n) x
    by_cases hts : t = s
    · subst hts
      exact ⟨x, hxt, rfl⟩
    · exact absurd (Set.mem_union_left _
        (mem_image_of_mem f (mem_iUnion.2 ⟨t, mem_iUnion.2 ⟨hts, hxt⟩⟩))) hy
  have hV2 : ∀ n s y, y ∈ V n s → ∀ x, f x = y → ∀ u, r u s → x ∉ F (n + 1) u := by
    intro n s y hy x hx u hu hxu
    rw [hV, Set.mem_compl_iff] at hy
    apply hy
    rw [← hx]
    exact Set.mem_union_right _ (mem_image_of_mem f (mem_iUnion.2 ⟨u, mem_iUnion.2 ⟨hu, hxu⟩⟩))
  -- each `y` has a neighbourhood meeting at most one member of the level-`n` family
  have hdisc : ∀ n (y : Y), ∃ N : Set Y, IsOpen N ∧ y ∈ N ∧
      ∃ t : S, ∀ s', (V n s' ∩ N).Nonempty → s' = t := by
    intro n y
    obtain ⟨x, hxy⟩ := hsurj y
    obtain ⟨t1, ht1⟩ := isCover_iff_forall_exists.1 (hcovF n) x
    have hmem1 : y ∈ f '' F n t1 := by
      rw [← hxy]
      exact mem_image_of_mem f ht1
    obtain ⟨t, ht, hmin⟩ := hwf.has_min {s | y ∈ f '' F n s} ⟨t1, hmem1⟩
    have ht' : y ∈ f '' F n t := ht
    obtain ⟨xt, hxt, hxty⟩ := ht'
    refine ⟨(f '' (⋃ u, ⋃ (_ : r u t), F n u) ∪ f '' (⋃ u, ⋃ (_ : r t u), F (n + 1) u))ᶜ,
      ((hImgCl n (fun u => r u t)).union (hImgCl (n + 1) (fun u => r t u))).isOpen_compl,
      ?_, t, ?_⟩
    · rw [Set.mem_compl_iff]
      intro hmem
      rcases hmem with h1 | h2
      · obtain ⟨z, hz, hzy⟩ := h1
        obtain ⟨u, hu⟩ := mem_iUnion.1 hz
        obtain ⟨hru, hzu⟩ := mem_iUnion.1 hu
        exact hmin u ⟨z, hzu, hzy⟩ hru
      · obtain ⟨z, hz, hzy⟩ := h2
        obtain ⟨u, hu⟩ := mem_iUnion.1 hz
        obtain ⟨htu, hzu⟩ := mem_iUnion.1 hu
        have hW' : z ∈ W (F n) u := hF12 n u hzu
        rw [hW] at hW'
        have hfz : f z ∈ f '' ⋃ v, ⋃ (_ : r v u), F n v :=
          ⟨xt, mem_iUnion.2 ⟨t, mem_iUnion.2 ⟨htu, hxt⟩⟩, hxty.trans hzy.symm⟩
        exact hW'.2 hfz
    · rintro s' ⟨y', hy'V, hy'N⟩
      rw [Set.mem_compl_iff] at hy'N
      rcases trichotomous_of r s' t with h | h | h
      · exfalso
        obtain ⟨x', hx', hfx'⟩ := hV1 n s' y' hy'V
        apply hy'N
        exact Set.mem_union_left _ ⟨x', mem_iUnion.2 ⟨s', mem_iUnion.2 ⟨h, hx'⟩⟩, hfx'⟩
      · exact h
      · exfalso
        obtain ⟨x'', hx''⟩ := hsurj y'
        obtain ⟨u, hu⟩ := isCover_iff_forall_exists.1 (hcovF (n + 1)) x''
        have hnot : ¬ r u s' := fun hus => hV2 n s' y' hy'V x'' hx'' u hus hu
        apply hy'N
        refine Set.mem_union_right _ ?_
        have htu : r t u := by
          rcases trichotomous_of r u s' with h1 | h1 | h1
          · exact absurd h1 hnot
          · subst h1
            exact h
          · exact htr t s' u h h1
        exact ⟨x'', mem_iUnion.2 ⟨u, mem_iUnion.2 ⟨htu, hu⟩⟩, hx''⟩
  -- the sets `V n s` cover `Y`
  have hYcov : ∀ y : Y, ∃ n s, y ∈ V n s := by
    intro y
    obtain ⟨x0, hx0⟩ := hsurj y
    obtain ⟨t1, ht1⟩ := isCover_iff_forall_exists.1 (hcovF 0) x0
    have hmem0 : ∃ m, y ∈ f '' F m t1 := ⟨0, by rw [← hx0]; exact mem_image_of_mem f ht1⟩
    obtain ⟨s0, hs0, hmin⟩ := hwf.has_min {s | ∃ m, y ∈ f '' F m s} ⟨t1, hmem0⟩
    have hs0' : ∃ m, y ∈ f '' F m s0 := hs0
    obtain ⟨n0, hn0⟩ := hs0'
    obtain ⟨x1, hx1, hfx1⟩ := hn0
    have hminr : ∀ t, r t s0 → ∀ m, y ∉ f '' F m t := by
      intro t htr' m hm
      have hex : ∃ m', y ∈ f '' F m' t := ⟨m, hm⟩
      exact hmin t hex htr'
    refine ⟨n0 + 1, s0, ?_⟩
    rw [hV, Set.mem_compl_iff]
    rintro (⟨z, hz, hzy⟩ | ⟨z, hz, hzy⟩)
    · obtain ⟨t, ht⟩ := mem_iUnion.1 hz
      obtain ⟨hts, hzt⟩ := mem_iUnion.1 ht
      rcases trichotomous_of r t s0 with h | h | h
      · exact hminr t h (n0 + 1) ⟨z, hzt, hzy⟩
      · exact hts h
      · have hW' : z ∈ W (F n0) t := hF12 n0 t hzt
        rw [hW] at hW'
        have hfz : f z ∈ f '' ⋃ u, ⋃ (_ : r u t), F n0 u :=
          ⟨x1, mem_iUnion.2 ⟨s0, mem_iUnion.2 ⟨h, hx1⟩⟩, hfx1.trans hzy.symm⟩
        exact hW'.2 hfz
    · obtain ⟨t, ht⟩ := mem_iUnion.1 hz
      obtain ⟨htr', hzt⟩ := mem_iUnion.1 ht
      exact hminr t htr' _ ⟨z, hzt, hzy⟩
  -- the σ-discrete open refinement
  refine ⟨ℕ × S, fun p => V p.1 p.2, ⟨?_, fun p => hVopen p.1 p.2⟩, ?_, ?_⟩
  · exact isCover_iff_forall_exists.2 fun y => by
      obtain ⟨n, s, hy⟩ := hYcov y
      exact ⟨(n, s), hy⟩
  · unfold IsRefinement
    intro p
    refine ⟨p.2, fun y hy => ?_⟩
    obtain ⟨x, hx, hxy⟩ := hV1 p.1 p.2 y hy
    rw [← hxy]
    exact (hFinv p.1).2.2.1 p.2 hx
  · refine ⟨fun n => {p : ℕ × S | p.1 = n}, fun n => ?_, fun p => ⟨p.1, rfl⟩⟩
    rw [locallyFiniteFamily_iff]
    intro y
    obtain ⟨N, hNo, hyN, t, hN⟩ := hdisc n y
    refine ⟨N, hNo.mem_nhds hyN, ?_⟩
    refine (Set.finite_singleton (⟨(n, t), rfl⟩ :
      ({p : ℕ × S | p.1 = n} : Set (ℕ × S)))).subset ?_
    intro i hi
    obtain ⟨⟨m, s⟩, hm⟩ := i
    have hms : m = n := hm
    have hi' : (V m s ∩ N).Nonempty := hi
    rw [hms] at hi'
    have hst : s = t := hN s hi'
    rw [Set.mem_singleton_iff]
    exact Subtype.ext (Prod.ext hms hst)

/-- Engelking 5.1.33. Paracompactness is preserved by closed mappings: if `X` is paracompact and
`f : X → Y` is a closed mapping of `X` onto `Y`, then `Y` is paracompact. Mappings include
continuity, as in the book, so `IsClosedMapping f` contributes the continuity of `f`. -/
theorem isParacompact_of_isClosedMapping_surjective
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsParacompact X) (f : X → Y) (hf : IsClosedMapping f)
    (hsurj : Function.Surjective f) :
    IsParacompact Y := by
  have hXn : IsNormalSpace X := isNormalSpace_of_isParacompact hX
  have hfc : Continuous f := hf.1
  have hfcl : ∀ C : Set X, IsClosed C → IsClosed (f '' C) := fun C hC => hf.2 C hC
  have : T2Space X := hX.1
  -- `Y` is normal (and hence `T₁`), by the separation of closed images
  have hYn : IsNormalSpace Y := by
    refine ⟨?_, fun A B hA hB hAB => ?_⟩
    · refine ⟨fun y => ?_⟩
      obtain ⟨x, rfl⟩ := hsurj y
      rw [← Set.image_singleton]
      exact hfcl _ isClosed_singleton
    · have hA' : IsClosed (f ⁻¹' A) := hA.preimage hfc
      have hB' : IsClosed (f ⁻¹' B) := hB.preimage hfc
      have hd : f ⁻¹' A ∩ f ⁻¹' B = ∅ := by
        rw [← Set.preimage_inter, hAB, Set.preimage_empty]
      obtain ⟨U', V', hU', hV', hAU', hBV', hUV'⟩ := hXn.2 _ _ hA' hB' hd
      refine ⟨(f '' U'ᶜ)ᶜ, (f '' V'ᶜ)ᶜ, (hfcl _ hU'.isClosed_compl).isOpen_compl,
        (hfcl _ hV'.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
      · intro y hy
        rw [Set.mem_compl_iff]
        rintro ⟨z, hz, hzy⟩
        have hzA : z ∈ f ⁻¹' A := by
          show f z ∈ A
          rw [hzy]
          exact hy
        exact hz (hAU' hzA)
      · intro y hy
        rw [Set.mem_compl_iff]
        rintro ⟨z, hz, hzy⟩
        have hzB : z ∈ f ⁻¹' B := by
          show f z ∈ B
          rw [hzy]
          exact hy
        exact hz (hBV' hzB)
      · ext y
        constructor
        · rintro ⟨h1, h2⟩
          rw [Set.mem_compl_iff] at h1 h2
          obtain ⟨x, rfl⟩ := hsurj y
          have hxU : x ∈ U' := by
            by_contra hc
            exact h1 ⟨x, hc, rfl⟩
          have hxV : x ∈ V' := by
            by_contra hc
            exact h2 ⟨x, hc, rfl⟩
          have hmem : x ∈ U' ∩ V' := ⟨hxU, hxV⟩
          rw [hUV'] at hmem
          simp at hmem
        · intro h
          simp at h
  have hYreg : IsRegularSpace Y := isRegularSpace_of_isNormalSpace_private hYn
  have htfae := tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite
    hYreg
  exact (htfae.out 2 1).1 (fun S A hA => sigma_discrete_refinement_private hX f hf hsurj S A hA)

end Engelking
