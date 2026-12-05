import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v w

/-! ### Auxiliary material: `S → ℕ` with `S` uncountable is not normal (Stone's argument).

For a set `S` of indices, the sets `A_i` below consist of the points of `S → ℕ` in which every value `j ≠ i`
is taken at most once. They are closed and, when `S` is uncountable, disjoint. Given an open `U ⊇ A_1`
we build finite sets `F_n` and points `x_n ∈ A_1` by recursion, and produce a point `z ∈ A_2` lying in the
closure of `U`. -/

section StoneCore

variable {S : Type w}

private def stoneA (i : ℕ) : Set (S → ℕ) :=
  {x | ∀ j : ℕ, j ≠ i → ∀ s t : S, x s = j → x t = j → s = t}

private theorem mem_stoneA {i : ℕ} {x : S → ℕ} :
    x ∈ stoneA (S := S) i ↔ ∀ j : ℕ, j ≠ i → ∀ s t : S, x s = j → x t = j → s = t :=
  Iff.rfl

private theorem isClosed_stoneA (i : ℕ) : IsClosed (stoneA (S := S) i) := by
  have key : ∀ (j : ℕ) (s t : S), IsClosed {x : S → ℕ | x s = j → x t = j → s = t} := by
    intro j s t
    by_cases hst : s = t
    · have hset : {x : S → ℕ | x s = j → x t = j → s = t} = Set.univ := by
        ext x
        simp [hst]
      rw [hset]
      exact isClosed_univ
    · have hset : {x : S → ℕ | x s = j → x t = j → s = t} =
          (((fun x : S → ℕ => x s) ⁻¹' {j}) ∩ ((fun x : S → ℕ => x t) ⁻¹' {j}))ᶜ := by
        ext x
        by_cases h1 : x s = j <;> by_cases h2 : x t = j <;> simp [h1, h2, hst]
      have hopen : IsOpen (((fun x : S → ℕ => x s) ⁻¹' {j}) ∩ ((fun x : S → ℕ => x t) ⁻¹' {j})) :=
        ((isOpen_discrete ({j} : Set ℕ)).preimage (continuous_apply s)).inter
          ((isOpen_discrete ({j} : Set ℕ)).preimage (continuous_apply t))
      rw [hset]
      exact hopen.isClosed_compl
  have hset : stoneA (S := S) i =
      ⋂ j : ℕ, ⋂ (_ : j ≠ i), ⋂ s : S, ⋂ t : S, {x : S → ℕ | x s = j → x t = j → s = t} := by
    ext x
    simp [stoneA]
  rw [hset]
  exact isClosed_iInter fun j => isClosed_iInter fun _ => isClosed_iInter fun s =>
    isClosed_iInter fun t => key j s t

private theorem disjoint_stoneA (hS : ¬ Countable S) : stoneA (S := S) 1 ∩ stoneA 2 = ∅ := by
  ext x
  simp only [Set.mem_inter_iff, Set.mem_empty_iff_false, iff_false]
  rintro ⟨h1, h2⟩
  rw [mem_stoneA] at h1 h2
  apply hS
  refine Function.Injective.countable (f := x) ?_
  intro s t hst
  by_contra hne
  by_cases hj : x s = 1
  · exact hne (h2 1 (by norm_num) s t hj (hst.symm.trans hj))
  · exact hne (h1 (x s) hj s t rfl hst.symm)

/-- Auxiliary: an injective-on-`G` map `S → ℕ` for a finite `G`. -/
private theorem exists_injOn_nat (G : Finset S) : ∃ e : S → ℕ, Set.InjOn e (G : Set S) := by
  classical
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat G
  refine ⟨fun s => if h : s ∈ G then f ⟨s, h⟩ else 0, ?_⟩
  intro a ha b hb hab
  have ha' : a ∈ G := ha
  have hb' : b ∈ G := hb
  simp only [ha', hb', ↓reduceDIte] at hab
  exact congrArg Subtype.val (hf hab)

private noncomputable def injNat (G : Finset S) : S → ℕ :=
  Classical.choose (exists_injOn_nat G)

private theorem injOn_injNat (G : Finset S) : Set.InjOn (injNat G) (G : Set S) :=
  Classical.choose_spec (exists_injOn_nat G)

/-- Auxiliary: extend `g` (injective on `F`) to `G` by giving the new points fresh values. -/
private noncomputable def extG [DecidableEq S] (F G : Finset S) (g : S → ℕ) : S → ℕ :=
  fun s => if s ∈ F then g s else (F.sup g + 1) + injNat G s

private theorem injOn_extG [DecidableEq S] {F G : Finset S} {g : S → ℕ} (hg : Set.InjOn g (F : Set S)) :
    Set.InjOn (extG F G g) (G : Set S) := by
  intro a ha b hb hab
  have ha' : a ∈ G := ha
  have hb' : b ∈ G := hb
  by_cases haF : a ∈ F <;> by_cases hbF : b ∈ F
  · simp only [extG, haF, hbF, ↓reduceIte] at hab
    exact hg haF hbF hab
  · simp only [extG, haF, hbF, ↓reduceIte] at hab
    have h1 : g a ≤ F.sup g := Finset.le_sup haF
    exfalso
    omega
  · simp only [extG, haF, hbF, ↓reduceIte] at hab
    have h1 : g b ≤ F.sup g := Finset.le_sup hbF
    exfalso
    omega
  · simp only [extG, haF, hbF, ↓reduceIte] at hab
    exact injOn_injNat G ha' hb' (by omega)

/-- Auxiliary: the value used to build `x_n` from `(F_n, g_n)`. -/
private def xof [DecidableEq S] (F : Finset S) (g : S → ℕ) : S → ℕ :=
  fun s => if s ∈ F then g s else 1

/-- Auxiliary: the recursion producing `(F_n, g_n)`. -/
private noncomputable def stState [DecidableEq S] (cyl : (S → ℕ) → Finset S) :
    ℕ → Finset S × (S → ℕ)
  | 0 => (∅, fun _ => 0)
  | n + 1 =>
    let G := (stState cyl n).1 ∪ cyl (xof (stState cyl n).1 (stState cyl n).2)
    (G, extG (stState cyl n).1 G (stState cyl n).2)

private theorem stF_succ_sub [DecidableEq S] (cyl : (S → ℕ) → Finset S) (n : ℕ) :
    (stState cyl n).1 ⊆ (stState cyl (n + 1)).1 :=
  fun _ hs => Finset.mem_union_left _ hs

private theorem stF_mono [DecidableEq S] (cyl : (S → ℕ) → Finset S) {n m : ℕ} (h : n ≤ m) :
    (stState cyl n).1 ⊆ (stState cyl m).1 := by
  induction h with
  | refl => exact Finset.Subset.refl _
  | step _ ih => exact ih.trans (stF_succ_sub cyl _)

private theorem stG_agree [DecidableEq S] (cyl : (S → ℕ) → Finset S) {n : ℕ} {s : S}
    (hs : s ∈ (stState cyl n).1) : (stState cyl (n + 1)).2 s = (stState cyl n).2 s := by
  show (if s ∈ (stState cyl n).1 then (stState cyl n).2 s else _) = _
  simp only [hs, ↓reduceIte]

private theorem stG_agree_mono [DecidableEq S] (cyl : (S → ℕ) → Finset S) {n m : ℕ} (h : n ≤ m)
    {s : S} (hs : s ∈ (stState cyl n).1) : (stState cyl m).2 s = (stState cyl n).2 s := by
  induction h with
  | refl => rfl
  | step hle ih =>
    rw [stG_agree cyl (stF_mono cyl hle hs)]
    exact ih

private theorem stInj [DecidableEq S] (cyl : (S → ℕ) → Finset S) (n : ℕ) :
    Set.InjOn (stState cyl n).2 ((stState cyl n).1 : Set S) := by
  induction n with
  | zero =>
    intro a ha
    simp [stState] at ha
  | succ n ih => exact injOn_extG ih

private theorem xof_mem [DecidableEq S] (cyl : (S → ℕ) → Finset S) (n : ℕ) :
    xof (stState cyl n).1 (stState cyl n).2 ∈ stoneA (S := S) 1 := by
  rw [mem_stoneA]
  intro j hj s t hs ht
  unfold xof at hs ht
  by_cases hsF : s ∈ (stState cyl n).1
  · by_cases htF : t ∈ (stState cyl n).1
    · simp only [hsF, htF, ↓reduceIte] at hs ht
      exact stInj cyl n hsF htF (hs.trans ht.symm)
    · simp only [hsF, htF, ↓reduceIte] at hs ht
      exact (hj ht.symm).elim
  · simp only [hsF, ↓reduceIte] at hs
    exact (hj hs.symm).elim

/-- Core of Stone's argument: for an open `U ⊇ A_1`, the closure of `U` meets `A_2`. -/
private theorem stone_core [DecidableEq S] (U : Set (S → ℕ)) (hU : IsOpen U)
    (hA : stoneA (S := S) 1 ⊆ U) :
    ∃ z ∈ stoneA (S := S) 2, z ∈ closure U := by
  classical
  have hcyl : ∀ x : S → ℕ, ∃ G : Finset S, x ∈ U →
      ∀ y : S → ℕ, (∀ s ∈ G, y s = x s) → y ∈ U := by
    intro x
    by_cases hx : x ∈ U
    · obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU x hx
      refine ⟨I, fun _ => ?_⟩
      intro y hy
      apply hsub
      rw [Set.mem_pi]
      intro s hs
      have hs' : s ∈ I := hs
      rw [hy s hs']
      exact (hu s hs').2
    · exact ⟨∅, fun h => absurd h hx⟩
  choose cyl hcyl using hcyl
  have hx1 : ∀ n, xof (stState cyl n).1 (stState cyl n).2 ∈ U :=
    fun n => hA (xof_mem cyl n)
  obtain ⟨z, hzF, hzO⟩ : ∃ z : S → ℕ,
      (∀ n s, s ∈ (stState cyl n).1 → z s = (stState cyl n).2 s) ∧
      (∀ s, (¬ ∃ n, s ∈ (stState cyl n).1) → z s = 2) := by
    refine ⟨fun s => if h : ∃ n, s ∈ (stState cyl n).1
        then (stState cyl (Classical.choose h)).2 s else 2, ?_, ?_⟩
    · intro n s hs
      have h : ∃ n, s ∈ (stState cyl n).1 := ⟨n, hs⟩
      show (if h : ∃ n, s ∈ (stState cyl n).1
        then (stState cyl (Classical.choose h)).2 s else 2) = _
      simp only [h, ↓reduceDIte]
      have hk := Classical.choose_spec h
      have e1 := stG_agree_mono cyl (le_max_left (Classical.choose h) n) hk
      have e2 := stG_agree_mono cyl (le_max_right (Classical.choose h) n) hs
      exact e1.symm.trans e2
    · intro s hs
      show (if h : ∃ n, s ∈ (stState cyl n).1
        then (stState cyl (Classical.choose h)).2 s else 2) = 2
      simp only [hs, ↓reduceDIte]
  have hzA2 : z ∈ stoneA (S := S) 2 := by
    rw [mem_stoneA]
    intro j hj s t hs ht
    by_cases hsE : ∃ n, s ∈ (stState cyl n).1
    · by_cases htE : ∃ n, t ∈ (stState cyl n).1
      · obtain ⟨n, hn⟩ := hsE
        obtain ⟨m, hm⟩ := htE
        have hsN : s ∈ (stState cyl (max n m)).1 := stF_mono cyl (le_max_left n m) hn
        have htN : t ∈ (stState cyl (max n m)).1 := stF_mono cyl (le_max_right n m) hm
        rw [hzF _ s hsN] at hs
        rw [hzF _ t htN] at ht
        exact stInj cyl (max n m) hsN htN (hs.trans ht.symm)
      · rw [hzO t htE] at ht
        exact absurd ht.symm hj
    · rw [hzO s hsE] at hs
      exact absurd hs.symm hj
  have hzcl : z ∈ closure U := by
    rw [mem_closure_iff]
    intro o ho hzo
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 ho z hzo
    have hev : ∀ᶠ N in Filter.atTop, ∀ s ∈ I,
        (∃ n, s ∈ (stState cyl n).1) → s ∈ (stState cyl N).1 := by
      rw [Filter.eventually_all_finset I]
      intro s _
      by_cases hsE : ∃ n, s ∈ (stState cyl n).1
      · obtain ⟨n, hn⟩ := hsE
        exact Filter.eventually_atTop.2 ⟨n, fun N hN _ => stF_mono cyl hN hn⟩
      · exact Filter.Eventually.of_forall fun N hN => absurd hN hsE
    obtain ⟨N, hN⟩ := hev.exists
    let y : S → ℕ := fun s =>
      if s ∈ (stState cyl (N + 1)).1 then xof (stState cyl N).1 (stState cyl N).2 s else 2
    have hyU : y ∈ U := by
      apply hcyl (xof (stState cyl N).1 (stState cyl N).2) (hx1 N) y
      intro s hs
      have hs' : s ∈ (stState cyl (N + 1)).1 := Finset.mem_union_right _ hs
      simp only [y, hs', ↓reduceIte]
    have hyO : y ∈ (I : Set S).pi u := by
      rw [Set.mem_pi]
      intro s hs
      have hs' : s ∈ I := hs
      have hyz : y s = z s := by
        by_cases hsE : ∃ n, s ∈ (stState cyl n).1
        · have hsN := hN s hs' hsE
          rw [hzF N s hsN]
          have hmem : s ∈ (stState cyl (N + 1)).1 := Finset.mem_union_left _ hsN
          simp only [y, hmem, xof, hsN, ↓reduceIte]
        · rw [hzO s hsE]
          have hnot : s ∉ (stState cyl (N + 1)).1 := fun h => hsE ⟨N + 1, h⟩
          simp only [y, hnot, ↓reduceIte]
      rw [hyz]
      exact (hu s hs').2
    exact ⟨y, hsub hyO, hyU⟩
  exact ⟨z, hzA2, hzcl⟩

/-- Stone's argument: for an uncountable index set `S`, `S → ℕ` does not have the separation property
of normal spaces. -/
private theorem not_sep_pi [DecidableEq S] (hS : ¬ Countable S) :
    ¬ (∀ A B : Set (S → ℕ), IsClosed A → IsClosed B → A ∩ B = ∅ →
      ∃ U V : Set (S → ℕ), IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅) := by
  intro hsep
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    hsep _ _ (isClosed_stoneA 1) (isClosed_stoneA 2) (disjoint_stoneA hS)
  obtain ⟨z, hzA2, hzcl⟩ := stone_core U hU hAU
  obtain ⟨w, hwV, hwU⟩ := mem_closure_iff.1 hzcl V hV (hBV hzA2)
  have hw : w ∈ U ∩ V := ⟨hwU, hwV⟩
  rw [hUV] at hw
  simp at hw

end StoneCore

/-- Transport of the separation property along a homeomorphism. -/
private theorem sep_of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y)
    (h : ∀ A B : Set X, IsClosed A → IsClosed B → A ∩ B = ∅ →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅) :
    ∀ A B : Set Y, IsClosed A → IsClosed B → A ∩ B = ∅ →
      ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  intro A B hA hB hAB
  have hAB' : e ⁻¹' A ∩ e ⁻¹' B = ∅ := by
    rw [← Set.preimage_inter, hAB, Set.preimage_empty]
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    h (e ⁻¹' A) (e ⁻¹' B) (hA.preimage e.continuous) (hB.preimage e.continuous) hAB'
  refine ⟨e.symm ⁻¹' U, e.symm ⁻¹' V, hU.preimage e.symm.continuous,
    hV.preimage e.symm.continuous, ?_, ?_, ?_⟩
  · intro y hy
    show e.symm y ∈ U
    apply hAU
    show e (e.symm y) ∈ A
    rw [e.apply_symm_apply]
    exact hy
  · intro y hy
    show e.symm y ∈ V
    apply hBV
    show e (e.symm y) ∈ B
    rw [e.apply_symm_apply]
    exact hy
  · rw [← Set.preimage_inter, hUV, Set.preimage_empty]

/-! ### The inverse system witnessing the failure of the universal statement

The index set is `ULift (Finset ℝ)` (finite subsets of `ℝ`, ordered by inclusion), and the space at a finite
set `σ` is the finite product `∏_{s∈σ} ℕ`. Its limit is homeomorphic to `ℕ^ℝ`, which is not normal. -/

open scoped Classical in
private noncomputable def rmkBond (σ ρ : ULift.{v} (Finset ℝ))
    (x : ∀ _ : σ.down, ULift.{u} ℕ) : ∀ _ : ρ.down, ULift.{u} ℕ :=
  fun s => if h : s.1 ∈ σ.down then x ⟨s.1, h⟩ else ULift.up 0

private abbrev rmkFiber (σ : ULift.{v} (Finset ℝ)) : Type u := ∀ _ : σ.down, ULift.{u} ℕ

private theorem rmkBond_apply {σ ρ : ULift.{v} (Finset ℝ)} (x : rmkFiber σ) (s : ρ.down)
    (hs : s.1 ∈ σ.down) : rmkBond σ ρ x s = x ⟨s.1, hs⟩ := by
  unfold rmkBond
  simp only [hs, ↓reduceDIte]

open scoped Classical in
private noncomputable def rmkSys : InverseSystem (ULift.{v} (Finset ℝ)) rmkFiber where
  bond := rmkBond
  continuous_bond := by
    intro σ ρ h
    have h' : ρ.down ⊆ σ.down := h
    apply continuous_pi
    intro s
    have hs : s.1 ∈ σ.down := h' s.2
    have key : (fun x : rmkFiber σ => rmkBond σ ρ x s) = fun x => x ⟨s.1, hs⟩ := by
      funext x
      exact rmkBond_apply x s hs
    rw [key]
    exact continuous_apply _
  bond_comp := by
    intro σ ρ τ hτρ hρσ
    have h1 : τ.down ⊆ ρ.down := hτρ
    have h2 : ρ.down ⊆ σ.down := hρσ
    funext x s
    have hρ : s.1 ∈ ρ.down := h1 s.2
    have hσ : s.1 ∈ σ.down := h2 hρ
    show rmkBond ρ τ (rmkBond σ ρ x) s = rmkBond σ τ x s
    rw [rmkBond_apply _ s hρ]
    exact (rmkBond_apply x ⟨s.1, hρ⟩ hσ).trans (rmkBond_apply x s hσ).symm
  bond_self := by
    intro σ
    funext x s
    show rmkBond σ σ x s = x s
    exact rmkBond_apply x s s.2
  directed := by
    intro σ ρ
    exact ⟨ULift.up (σ.down ∪ ρ.down), Finset.subset_union_left, Finset.subset_union_right⟩

private theorem rmkFiber_perfectlyNormal (σ : ULift.{v} (Finset ℝ)) :
    IsPerfectlyNormal (rmkFiber.{u, v} σ) :=
  isPerfectlyNormal_iff.2 ⟨inferInstance, inferInstance⟩

private noncomputable def rmkToFun (x : rmkSys.Limit) : ℝ → ULift.{u} ℕ :=
  fun s => x.1 (ULift.up.{v} {s}) ⟨s, Finset.mem_singleton_self s⟩

private noncomputable def rmkInv (y : ℝ → ULift.{u} ℕ) : rmkSys.Limit :=
  ⟨fun σ s => y s.1, by
    intro σ ρ hle
    funext s
    have h' : ρ.down ⊆ σ.down := hle
    exact rmkBond_apply (fun t => y t.1) s (h' s.2)⟩

private noncomputable def rmkHomeo : rmkSys.Limit ≃ₜ (ℝ → ULift.{u} ℕ) where
  toFun := rmkToFun
  invFun := rmkInv
  left_inv x := by
    apply Subtype.ext
    funext σ s
    have hle : (ULift.up.{v} ({s.1} : Finset ℝ)) ≤ σ :=
      (Finset.singleton_subset_iff.2 s.2 : ({s.1} : Finset ℝ) ⊆ σ.down)
    have hth := congrFun (x.2 σ (ULift.up.{v} {s.1}) hle) ⟨s.1, Finset.mem_singleton_self _⟩
    have key : rmkBond σ (ULift.up.{v} {s.1}) (x.1 σ) ⟨s.1, Finset.mem_singleton_self _⟩ = x.1 σ s :=
      rmkBond_apply (x.1 σ) ⟨s.1, Finset.mem_singleton_self _⟩ s.2
    exact hth.symm.trans key
  right_inv y := by
    funext s
    rfl
  continuous_toFun := by
    refine continuous_pi fun s => ?_
    show Continuous fun x : rmkSys.Limit => x.1 (ULift.up.{v} {s}) ⟨s, Finset.mem_singleton_self s⟩
    have h1 : Continuous fun x : rmkSys.Limit => x.1 (ULift.up.{v} {s}) :=
      (continuous_apply _).comp continuous_subtype_val
    exact (continuous_apply
      (⟨s, Finset.mem_singleton_self s⟩ : ↥(ULift.up.{v} ({s} : Finset ℝ)).down)).comp h1
  continuous_invFun :=
    Continuous.subtype_mk (continuous_pi fun σ => continuous_pi fun s => continuous_apply s.1) _

/-- Engelking 2.5.D.remark-normality. The limit of an inverse system (indexed by an arbitrary directed
set, not only by the positive integers) of perfectly normal spaces need not be normal: the universal
statement "every such limit is normal" is false. This follows from the example of 2.5.3 together with
2.3.E(a). -/
theorem not_forall_isNormalSpace_limit_of_isPerfectlyNormal :
    ¬ ∀ (Idx : Type v) [Preorder Idx] (X : Idx → Type u) [∀ σ, TopologicalSpace (X σ)]
      (S : InverseSystem Idx X),
      (∀ σ, IsPerfectlyNormal (X σ)) → IsNormalSpace S.Limit := by
  intro h
  have hNL := h (ULift.{v} (Finset ℝ)) rmkFiber rmkSys rmkFiber_perfectlyNormal
  unfold IsNormalSpace at hNL
  obtain ⟨-, hsepL⟩ := hNL
  have hS : ¬ Countable ℝ := fun hc => Cardinal.not_countable_real (Set.countable_univ_iff.2 hc)
  have e1 : rmkSys.Limit ≃ₜ (ℝ → ℕ) :=
    rmkHomeo.trans (Homeomorph.piCongrRight fun _ => Homeomorph.ulift)
  exact not_sep_pi hS (sep_of_homeomorph e1 hsepL)

/-- Engelking 2.5.D.remark-normality (cited from Problem 2.7.16(b), not proved here). The limit of an
inverse sequence of perfectly normal spaces is perfectly normal. -/
def Cited.perfectlyNormal_limit_of_inverseSequence : Prop :=
  ∀ (X : ℕ+ → Type u) [∀ i, TopologicalSpace (X i)] (S : InverseSequence X),
    (∀ i, IsPerfectlyNormal (X i)) → IsPerfectlyNormal S.Limit

/-- Engelking 2.5.D.remark-normality (cited from the remark to Problem 2.7.16, not proved here). The
analogous statement for normal spaces fails: the limit of an inverse sequence of normal spaces need
not be normal. -/
def Cited.not_normal_limit_of_normal_inverseSequence : Prop :=
  ¬ ∀ (X : ℕ+ → Type u) [∀ i, TopologicalSpace (X i)] (S : InverseSequence X),
    (∀ i, IsNormalSpace (X i)) → IsNormalSpace S.Limit

/-- Engelking 2.5.D.remark-normality (cited from the remark to Problem 2.7.16, not proved here). The
analogous statement for hereditarily normal spaces fails: the limit of an inverse sequence of
hereditarily normal spaces need not be hereditarily normal. -/
def Cited.not_hereditarilyNormal_limit_of_hereditarilyNormal_inverseSequence : Prop :=
  ¬ ∀ (X : ℕ+ → Type u) [∀ i, TopologicalSpace (X i)] (S : InverseSequence X),
    (∀ i, IsHereditarilyNormal (X i)) → IsHereditarilyNormal S.Limit

end Engelking
