{
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapSidecarContainers(f): { sidecarContainers: std.map(f, super.sidecarContainers) },
  mcbackup: {
    // Allowed values: `"tar"`, `"restic"`, `"rclone"`, `"rsync"`
    withBackupMethod(backupMethod): { mcbackup+: { backupMethod: backupMethod } },
    withResticRepository(resticRepository): { mcbackup+: { resticRepository: resticRepository } },
  },
  minecraftServer: {
    autoCurseForge: {
      apiKey: {
        withExistingSecret(existingSecret): { minecraftServer+: { autoCurseForge+: { apiKey+: { existingSecret: existingSecret } } } },
        withKey(key): { minecraftServer+: { autoCurseForge+: { apiKey+: { key: key } } } },
        withSecretKey(secretKey): { minecraftServer+: { autoCurseForge+: { apiKey+: { secretKey: secretKey } } } },
      },
      // Transforms each element using the function f.
      mapExcludeMods(f): { minecraftServer+: { autoCurseForge+: { excludeMods: std.map(f, super.excludeMods) } } },
      // Transforms each element using the function f.
      mapIncludeMods(f): { minecraftServer+: { autoCurseForge+: { includeMods: std.map(f, super.includeMods) } } },
      withApiKey(apiKey): { minecraftServer+: { autoCurseForge+: { apiKey: apiKey } } },
      // **Note:** This function merges passed data with existing values
      withApiKeyMixin(apiKey): { minecraftServer+: { autoCurseForge+: { apiKey+: apiKey } } },
      withExcludeIncludeFile(excludeIncludeFile): { minecraftServer+: { autoCurseForge+: { excludeIncludeFile: excludeIncludeFile } } },
      withExcludeMods(excludeMods): { minecraftServer+: { autoCurseForge+: { excludeMods: if std.isArray(v=excludeMods) then excludeMods else [excludeMods] } } },
      // **Note:** This function appends passed data to existing values
      withExcludeModsMixin(excludeMods): { minecraftServer+: { autoCurseForge+: { excludeMods+: if std.isArray(v=excludeMods) then excludeMods else [excludeMods] } } },
      withFileId(fileId): { minecraftServer+: { autoCurseForge+: { fileId: fileId } } },
      withFilenameMatcher(filenameMatcher): { minecraftServer+: { autoCurseForge+: { filenameMatcher: filenameMatcher } } },
      withForceSynchronize(forceSynchronize): { minecraftServer+: { autoCurseForge+: { forceSynchronize: forceSynchronize } } },
      withIncludeMods(includeMods): { minecraftServer+: { autoCurseForge+: { includeMods: if std.isArray(v=includeMods) then includeMods else [includeMods] } } },
      // **Note:** This function appends passed data to existing values
      withIncludeModsMixin(includeMods): { minecraftServer+: { autoCurseForge+: { includeMods+: if std.isArray(v=includeMods) then includeMods else [includeMods] } } },
      withOverridesSkipExisting(overridesSkipExisting): { minecraftServer+: { autoCurseForge+: { overridesSkipExisting: overridesSkipExisting } } },
      withPageUrl(pageUrl): { minecraftServer+: { autoCurseForge+: { pageUrl: pageUrl } } },
      withParallelDownloads(parallelDownloads): { minecraftServer+: { autoCurseForge+: { parallelDownloads: parallelDownloads } } },
      // Allowed values: `""`, `"WORLD_FILE"`, `"OVERRIDES"`
      withSetLevelFrom(setLevelFrom): { minecraftServer+: { autoCurseForge+: { setLevelFrom: setLevelFrom } } },
      withSlug(slug): { minecraftServer+: { autoCurseForge+: { slug: slug } } },
    },
    // Transforms each element using the function f.
    mapModUrls(f): { minecraftServer+: { modUrls: std.map(f, super.modUrls) } },
    // Transforms each element using the function f.
    mapPluginUrls(f): { minecraftServer+: { pluginUrls: std.map(f, super.pluginUrls) } },
    // Transforms each element using the function f.
    mapSpigetResources(f): { minecraftServer+: { spigetResources: std.map(f, super.spigetResources) } },
    modrinth: {
      // Transforms each element using the function f.
      mapProjects(f): { minecraftServer+: { modrinth+: { projects: std.map(f, super.projects) } } },
      // Allowed values: `"release"`, `"beta"`, `"alpha"`, `"default"`
      withAllowedVersionType(allowedVersionType): { minecraftServer+: { modrinth+: { allowedVersionType: allowedVersionType } } },
      // Allowed values: `"none"`, `"required"`, `"optional"`
      withDownloadDependencies(downloadDependencies): { minecraftServer+: { modrinth+: { downloadDependencies: downloadDependencies } } },
      withProjects(projects): { minecraftServer+: { modrinth+: { projects: if std.isArray(v=projects) then projects else [projects] } } },
      // **Note:** This function appends passed data to existing values
      withProjectsMixin(projects): { minecraftServer+: { modrinth+: { projects+: if std.isArray(v=projects) then projects else [projects] } } },
    },
    // Allowed values: `"default"`
    withAllowNether(allowNether): { minecraftServer+: { allowNether: allowNether } },
    // Allowed values: `"default"`
    withAnnouncePlayerAchievements(announcePlayerAchievements): { minecraftServer+: { announcePlayerAchievements: announcePlayerAchievements } },
    withAutoCurseForge(autoCurseForge): { minecraftServer+: { autoCurseForge: autoCurseForge } },
    // **Note:** This function merges passed data with existing values
    withAutoCurseForgeMixin(autoCurseForge): { minecraftServer+: { autoCurseForge+: autoCurseForge } },
    withDifficulty(difficulty): { minecraftServer+: { difficulty: difficulty } },
    // Allowed values: `"default"`
    withEnableCommandBlock(enableCommandBlock): { minecraftServer+: { enableCommandBlock: enableCommandBlock } },
    // Allowed values: `"default"`
    withEnforceSecureProfile(enforceSecureProfile): { minecraftServer+: { enforceSecureProfile: enforceSecureProfile } },
    // Allowed values: `"true"`, `"TRUE"`, `"false"`, `"FALSE"`
    withEula(eula): { minecraftServer+: { eula: eula } },
    // Allowed values: `"default"`
    withForcegameMode(forcegameMode): { minecraftServer+: { forcegameMode: forcegameMode } },
    // Allowed values: `"default"`
    withFtbLegacyJavaFixer(ftbLegacyJavaFixer): { minecraftServer+: { ftbLegacyJavaFixer: ftbLegacyJavaFixer } },
    // Allowed values: `"default"`
    withGenerateStructures(generateStructures): { minecraftServer+: { generateStructures: generateStructures } },
    // Allowed values: `"default"`
    withHardcore(hardcore): { minecraftServer+: { hardcore: hardcore } },
    // Allowed values: `"default"`
    withMaxBuildHeight(maxBuildHeight): { minecraftServer+: { maxBuildHeight: maxBuildHeight } },
    // Allowed values: `"default"`
    withMaxPlayers(maxPlayers): { minecraftServer+: { maxPlayers: maxPlayers } },
    // Allowed values: `"default"`
    withMaxTickTime(maxTickTime): { minecraftServer+: { maxTickTime: maxTickTime } },
    // Allowed values: `"default"`
    withMaxWorldSize(maxWorldSize): { minecraftServer+: { maxWorldSize: maxWorldSize } },
    withModUrls(modUrls): { minecraftServer+: { modUrls: if std.isArray(v=modUrls) then modUrls else [modUrls] } },
    // **Note:** This function appends passed data to existing values
    withModUrlsMixin(modUrls): { minecraftServer+: { modUrls+: if std.isArray(v=modUrls) then modUrls else [modUrls] } },
    withModrinth(modrinth): { minecraftServer+: { modrinth: modrinth } },
    // **Note:** This function merges passed data with existing values
    withModrinthMixin(modrinth): { minecraftServer+: { modrinth+: modrinth } },
    // Allowed values: `"default"`
    withOnlineMode(onlineMode): { minecraftServer+: { onlineMode: onlineMode } },
    // Allowed values: `"default"`
    withOverrideServerProperties(overrideServerProperties): { minecraftServer+: { overrideServerProperties: overrideServerProperties } },
    withPluginUrls(pluginUrls): { minecraftServer+: { pluginUrls: if std.isArray(v=pluginUrls) then pluginUrls else [pluginUrls] } },
    // **Note:** This function appends passed data to existing values
    withPluginUrlsMixin(pluginUrls): { minecraftServer+: { pluginUrls+: if std.isArray(v=pluginUrls) then pluginUrls else [pluginUrls] } },
    // Allowed values: `"default"`
    withPvp(pvp): { minecraftServer+: { pvp: pvp } },
    // Allowed values: `"default"`
    withSpawnAnimals(spawnAnimals): { minecraftServer+: { spawnAnimals: spawnAnimals } },
    // Allowed values: `"default"`
    withSpawnMonsters(spawnMonsters): { minecraftServer+: { spawnMonsters: spawnMonsters } },
    // Allowed values: `"default"`
    withSpawnNPCs(spawnNPCs): { minecraftServer+: { spawnNPCs: spawnNPCs } },
    // Allowed values: `"default"`
    withSpawnProtection(spawnProtection): { minecraftServer+: { spawnProtection: spawnProtection } },
    withSpigetResources(spigetResources): { minecraftServer+: { spigetResources: if std.isArray(v=spigetResources) then spigetResources else [spigetResources] } },
    // **Note:** This function appends passed data to existing values
    withSpigetResourcesMixin(spigetResources): { minecraftServer+: { spigetResources+: if std.isArray(v=spigetResources) then spigetResources else [spigetResources] } },
    // Server type: Refer to https://docker-minecraft-server.readthedocs.io/en/latest/types-and-platforms/
    //
    // Default: `"VANILLA"`
    withType(type): { minecraftServer+: { type: type } },
    // Minecraft version for all server types: Such as LATEST, SNAPSHOT, or a specific version. Refer to https://docker-minecraft-server.readthedocs.io/en/latest/versions/minecraft/
    //
    // Default: `"LATEST"`
    withVersion(version): { minecraftServer+: { version: version } },
    // Allowed values: `"default"`
    withViewDistance(viewDistance): { minecraftServer+: { viewDistance: viewDistance } },
  },
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  withExtraPodSpec(extraPodSpec): { extraPodSpec: extraPodSpec },
  // **Note:** This function merges passed data with existing values
  withExtraPodSpecMixin(extraPodSpec): { extraPodSpec+: extraPodSpec },
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  withMcbackup(mcbackup): { mcbackup: mcbackup },
  // **Note:** This function merges passed data with existing values
  withMcbackupMixin(mcbackup): { mcbackup+: mcbackup },
  withMinecraftServer(minecraftServer): { minecraftServer: minecraftServer },
  // **Note:** This function merges passed data with existing values
  withMinecraftServerMixin(minecraftServer): { minecraftServer+: minecraftServer },
  withSidecarContainers(sidecarContainers): { sidecarContainers: if std.isArray(v=sidecarContainers) then sidecarContainers else [sidecarContainers] },
  // **Note:** This function appends passed data to existing values
  withSidecarContainersMixin(sidecarContainers): { sidecarContainers+: if std.isArray(v=sidecarContainers) then sidecarContainers else [sidecarContainers] },
}
